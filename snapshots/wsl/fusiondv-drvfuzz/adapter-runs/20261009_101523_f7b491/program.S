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
li x13, 0x17182247d241a378
li x14, 0xa7be2c01ff2b76e2
li x15, 0xbc49b6e4853469ff
li x16, 0xadb1557f532ab434
li x17, 0x2b8bef3aad4b3fc5
li x18, 0xe2edfc60211c077a
li x19, 0xc216ba01039a6a21
li x20, 0x3c5ddd8e4338757e
li x8, 0xf896e232eae6aab9
fmv.d.x f13, x8
li x8, 0x50796445d63b07a2
fmv.d.x f14, x8
li x8, 0x382b2da8437ba5e4
fmv.d.x f15, x8
li x8, 0xde48d4652f53d87
fmv.d.x f16, x8
li x8, 0x31fcf8ca51d13d09
fmv.d.x f17, x8
li x8, 0x88fe4ec5a2f03c58
fmv.d.x f18, x8
li x8, 0x20ea029d7001e8e6
fmv.d.x f19, x8
li x8, 0x98b525da4a0ba780
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2974c618af44654f
sd x10, 0(x9)
li x10, 0x6f4e56f7ab9694f
sd x10, 8(x9)
li x10, 0x90afaee06e66755a
sd x10, 16(x9)
li x10, 0x35695563068a991a
sd x10, 24(x9)
li x10, 0x6e3510f78c8f6ca0
sd x10, 32(x9)
li x10, 0x9971461731677624
sd x10, 40(x9)
li x10, 0x1b46929dee5a370a
sd x10, 48(x9)
li x10, 0x4ac54d7c3db52aed
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x19, x20
li x16, 1 # SDModel boundary_value: integer boundary operand
sh3add x20, x16, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f15, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x13, 42
li x14, -1 # SDModel boundary_value: integer boundary operand
sltu x14, x14, x15
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x19, 1(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
c.addiw x19, 31
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x13, x15, x17
c.lui x13, 0xfffed
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.tso
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x20, x20
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x13, x18
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 10(x10)
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f16, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x16, x20, (x10)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x15, x19, x14
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x17, 13(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.ebreak
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f20, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x16, x17
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
max x20, x20, x18
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x20, 10(x10)
li x18, -1 # SDModel boundary_value: integer boundary operand
cpop x14, x18
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x15, x18
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x17, x15, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f13, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrsi x19, time, 25
fltq.d x16, f14, f14
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f14, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
sll x15, x15, x20
li x17, 0 # SDModel boundary_value: integer boundary operand
bseti x17, x17, 44
li x16, -1 # SDModel boundary_value: integer boundary operand
mulh x20, x16, x19
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x20, x16, x18
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x15, x20, x16
li x15, -1 # SDModel boundary_value: integer boundary operand
mulhsu x16, x15, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bset x15, x14, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f15, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fle.s x18, f19, f19
csrrs x19, fflags, x0
li x12, 2415919055
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x19, x20, (x12)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x14, x16
li x15, 0 # SDModel boundary_value: integer boundary operand
c.andi x15, 19
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x11)
li x20, -1 # SDModel boundary_value: integer boundary operand
sh1add x13, x20, x20
li x18, -1 # SDModel boundary_value: integer boundary operand
sltiu x14, x18, -850
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f17, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x13, x20, (x10)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x15
csrrs x16, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x14, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f17, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sh1add x13, x17, x15
fsgnjx.d f16, f20, f20
csrrs x17, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x14, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f18, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 630137494 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 734550213 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f18, f20, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f15, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srli x14, 26
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x14, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f15, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
or x17, x19, x15
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x17, x13, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
zext.h x14, x17
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x20, x14, x16
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x14
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x18, x18
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x13, 12(x11)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x15, x17, 16
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x18, x20
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x15, x16, (x11)
li x15, 0 # SDModel boundary_value: integer boundary operand
orc.b x18, x15
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x20, rne
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x16, x13, x18
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x18, x20
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x16, x18, (x12)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x15, x18
fmaxm.s f20, f19, f19
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x15, 55
c.li x17, 1
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x20, x20, x20
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sll x15, x13, x13
fminm.d f17, f15, f18
csrrs x18, fflags, x0
li x9, 2415919066
li x14, -1 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x14, x16, (x9)
li x9, 2415919046
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x14, x18, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f16, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x17, x16, (x10)
li x16, -1 # SDModel boundary_value: integer boundary operand
c.slli x16, 52
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x20, x20
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 8(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f15, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fleq.s x20, f19, f13
csrrs x15, fflags, x0
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 4(x10)
csrrs x13, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.rl x19, x20, (x8)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x18, x14, (x11)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f17, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
sext.b x14, x13
fence.i
fence.i
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x18, 0(x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f17, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x15, x19, x18
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x18, x15, x16
fleq.d x13, f19, f19
csrrs x13, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x19, 12(sp)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x17, x19, (x9)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x14, x17, x20
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x19, x17, x17
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x16, x20, x15
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x20, x15
fminm.s f17, f16, f13
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f16, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 11(x8)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x14, dyn
csrrs x14, fflags, x0
li x11, 2415919059
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x15, x19, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f20, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.and x13, x13
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 12(x10)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f13, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
clz x15, x17
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x16, x19, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x18
csrrs x18, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.aq x15, x20, (x11)
fnmsub.s f20, f20, f16, f16, rmm
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x13, rmm
csrrs x13, fflags, x0
c.lui x17, 0xfffff
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f15, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f15, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x16, x17, 27
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
srl x13, x18, x18
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x20, x17, 32
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x15, 11(x11)
li x19, 1 # SDModel boundary_value: integer boundary operand
bseti x16, x19, 23
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f15, f20, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x14, x19
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add x18, x17, x20
li x20, 0 # SDModel boundary_value: integer boundary operand
srai x18, x20, 23
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 4(sp)
fence.i
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x13, x13, -37
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f20, 15(x8)
csrrs x14, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x14, x15, (x9)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x13, x18, x17
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clzw x17, x18
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x13, x19
fence.i
li x19, 0 # SDModel boundary_value: integer boundary operand
srliw x15, x19, 30
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
xori x20, x17, -923
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f13, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fnmadd.s f16, f16, f16, f20, dyn
csrrs x18, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x16, x18, (x12)
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 9(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x20, x15
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 12(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f19, f17, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.tso
li x15, -1 # SDModel boundary_value: integer boundary operand
srli x17, x15, 62
li x14, 0 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f20, f16, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f16, f14, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
subw x14, x14, x19
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x17, 3(x11)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x17, dyn
csrrs x18, fflags, x0
c.nop
fence.i
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x15, x16, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f14, f17, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x19, x16, (x12)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x16, rup
csrrs x13, fflags, x0
fence i, i
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d x17, x20, (x8)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x19, x20, x16
li x11, 2415919055
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x16, x15, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.s f15, f16, f15
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f13, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 0(sp)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x14, x16, x14
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d x14, x15, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x13, x18
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x16, x13
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x19, x17
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x13, x14, x14
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x15, x13
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 16(sp)
li x20, 1 # SDModel boundary_value: integer boundary operand
sh1add x14, x20, x13
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x13, x13
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 15(x10)
c.li x13, 4
fence.i
fltq.s x16, f13, f17
csrrs x19, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x16, x18, 46
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 7(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x19, x14
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f20, f17, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmin.s f19, f13, f13
csrrs x13, fflags, x0
fleq.d x20, f19, f15
csrrs x18, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
mulh x19, x16, x17
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 10(x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f17, f15, f14, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fminm.d f17, f14, f18
csrrs x13, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f13, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -683906905461996968
li x17, -1 # SDModel boundary_value: integer boundary operand
csrrw x20, mtval, x17
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x14
csrrs x13, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x14, x15, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f13, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.d f19, f19, f19
csrrs x17, fflags, x0
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x19, x16
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f18, f19, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
slti x19, x14, 996
fence.i
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x20, 4(sp)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x14, 1
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x18, x16
li x14, -1 # SDModel boundary_value: integer boundary operand
c.slli x14, 22
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f20, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x20, x18, -103
fminm.s f19, f15, f15
csrrs x18, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x20, x20, 22
fmaxm.d f14, f16, f16
csrrs x14, fflags, x0
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x14, x20, x16
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x13, x17, (x12)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x20, x20, x18
li x14, -1 # SDModel boundary_value: integer boundary operand
sraw x15, x14, x14
li x9, 2415919038
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x13, x20, (x9)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x16, 0(x9)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
bclr x15, x16, x20
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srli x13, 25
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f19, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x16, x16, (x12)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x13, x16, x13
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
binv x19, x17, x19
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x13, x19
fence.i
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
xori x16, x19, -1943
li x17, -1 # SDModel boundary_value: integer boundary operand
binv x18, x17, x19
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x15, rup
csrrs x14, fflags, x0
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
max x18, x16, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f14, f13, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f18, f19, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x13, 50
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x18, x16
flt.d x19, f20, f20
csrrs x14, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x16, -24
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
bclri x19, x16, 31
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f16, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x10, 2415919062
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x15, x14, (x10)
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 13(x9)
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x14, rne
csrrs x16, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
slli.uw x13, x20, 61
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x19, x19, 27
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x15, dyn
csrrs x13, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x13
csrrs x15, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x15, x15
li x19, -1 # SDModel boundary_value: integer boundary operand
srliw x20, x19, 6
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f16, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -221222851147435748 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -8333071443034512874 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f19, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x20
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
clz x20, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f16, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x17, x16, -60
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x13, x17, (x10)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x15, dyn
csrrs x20, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sext.h x17, x20
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x14, x18, 3
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f14, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x17, x13, (x8)
lui x16, 135168
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x16
csrrs x18, fflags, x0
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 9(x12)
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f13, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x18, x19, 28
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x18, x13
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 16(x9)
fmax.d f17, f17, f17
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f16, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
slt x14, x17, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f20, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f16, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.nop
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 8(sp)
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x14, rmm
csrrs x20, fflags, x0
fence orw, iw
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fadd.d f13, f20, f20, rdn
csrrs x17, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x19
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919053
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x20, x17, (x12)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x15, x19, x17
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x15, -1 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919070
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x19, x13, (x10)
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 2(x10)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x16, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f17, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 16(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x16
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f17, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
ctzw x16, x19
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x20, x14
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srli x18, x14, 35
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f14, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fleq.s x14, f16, f13
csrrs x20, fflags, x0
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 11(x12)
li x19, -1 # SDModel boundary_value: integer boundary operand
sra x14, x19, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 3(x11)
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 2(x11)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 16(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f13, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f20, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x14, 3(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f15, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f13, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f19, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x18, 4(sp)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x16, x14
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x14, rne
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f15, f13, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x20, x20, 18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sra x14, x18, x14
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.aq x16, x15, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f14, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 9(x12)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
or x17, x14, x14
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 8(x11)
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x20, x14
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x17, x19
li x19, 1 # SDModel boundary_value: integer boundary operand
bclri x20, x19, 7
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x14, x20, -575
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x16, x13, 28
c.li x17, 8
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 10(x8)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x13, 9
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x14, x13, x14
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x17, rne
csrrs x14, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x14, x20, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f16, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
mulhsu x15, x16, x17
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x18, 27
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x14
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f14, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x13, x17, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f16, f20, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x17, x16, x13
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x19, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f13, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f19, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fadd.d f18, f15, f15, dyn
csrrs x17, fflags, x0
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x13, x13
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x15, 5(x11)
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f16, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 8(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.andi x14, -14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x10)
li x19, 0 # SDModel boundary_value: integer boundary operand
mul x15, x19, x16
li x13, 1 # SDModel boundary_value: integer boundary operand
srl x14, x13, x19
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x20, x19, x20
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x13, x18, (x10)
li x11, 2415919045
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x15, x20, (x11)
fence.i
fltq.d x14, f13, f18
csrrs x14, fflags, x0
fence rw, iorw
fnmsub.s f13, f19, f16, f16, rtz
csrrs x18, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x14, 56
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x15, x14, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f19, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x16, 16(sp)
li x16, 0 # SDModel boundary_value: integer boundary operand
zext.h x15, x16
fli.d f17, 0x1.0p-16
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f20, f14, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x13, x18, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f13, f14, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f18, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f15, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x13, x18, 12
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srai x15, x17, 18
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x17, x19, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f14, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f19, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x14, x18, x16
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f16, f19, f20, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 0(sp)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x14, x18, x19
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sra x16, x16, x14
li x15, 1 # SDModel boundary_value: integer boundary operand
ctzw x20, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x19, x16, (x12)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x14, x14
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x20, x19
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x16, x14, x16
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x16, x19, (x10)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x16, x14, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f15, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence rw, iw
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x18, x13, x18
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x16, x19, x17
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x14, x18, 1
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x14, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f15, f18, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
mulhu x13, x20, x14
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x20, x19
fence.i
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f18, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
slli x13, x16, 51
lui x16, 806912
li x9, 2415919059
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x15, x20, (x9)
fence.i
fleq.s x14, f15, f19
csrrs x15, fflags, x0
flt.d x14, f18, f18
csrrs x17, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
and x17, x16, x13
fltq.s x20, f14, f20
csrrs x14, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
add x18, x14, x19
fmax.s f15, f16, f16
csrrs x17, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x16, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1542334530 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 39378026 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f17, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
max x15, x19, x13
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x15, rmm
csrrs x16, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x12)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x16, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x13, -28
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f13, f15, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
srl x19, x18, x18
li x18, 1 # SDModel boundary_value: integer boundary operand
cpop x18, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f14, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f20, f15, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f19, f20, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x18, rne
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x15, x20
fminm.s f19, f19, f16
csrrs x16, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x15, x16, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.s f14, f16, f19
csrrs x20, fflags, x0
fltq.d x16, f18, f17
csrrs x13, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
binvi x16, x14, 33
li x16, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x16
csrrs x16, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x14, x13, (x9)
li x17, 1 # SDModel boundary_value: integer boundary operand
slli x17, x17, 40
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 10(x8)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x19, x17, (x11)
li x16, 0 # SDModel boundary_value: integer boundary operand
sext.b x16, x16
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x19, x18, (x8)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x19, x16, x16
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x14, x17, (x11)
li x20, 1 # SDModel boundary_value: integer boundary operand
sext.b x18, x20
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 12(x11)
fmaxm.d f13, f13, f14
csrrs x17, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x17, x18, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 10(x8)
csrrs x16, fflags, x0
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 14(x11)
csrrs x17, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
bexti x14, x15, 15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f14, f18, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x18, x16, (x10)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
bset x15, x18, x13
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f13, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x15, 11
li x19, -7842040567609214945
li x19, -1 # SDModel boundary_value: integer boundary operand
csrrw x17, mtval2, x19
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x16, 13(x9)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x20, x15, 9
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x14, x18, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 291441715 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f16, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 13(x11)
fence.i
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 8(x10)
csrrs x19, fflags, x0
fleq.s x16, f14, f16
csrrs x13, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sh3add x18, x19, x13
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x13, rdn
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f20, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919045
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x14, x20, (x8)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x20, x19, x19
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 6(x12)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x14, x19, (x12)
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x11)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x20, x13, 59
fence.i
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
addi x19, x15, -1761
c.li x17, 31
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x14, x15
li x14, 1 # SDModel boundary_value: integer boundary operand
xor x18, x14, x18
li x19, -1 # SDModel boundary_value: integer boundary operand
srliw x20, x19, 20
li x14, -1 # SDModel boundary_value: integer boundary operand
andi x13, x14, 334
li x17, 1 # SDModel boundary_value: integer boundary operand
add.uw x16, x17, x16
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x15, 16(sp)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x14, x17, x15
li x19, 1 # SDModel boundary_value: integer boundary operand
sll x15, x19, x17
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x20, x18
li x20, 1 # SDModel boundary_value: integer boundary operand
mulhu x14, x20, x17
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x20, dyn
csrrs x15, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
min x13, x20, x14
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x16, x16, -246
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f20, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f14, f16, f20, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f15, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f13, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x16, x16, 31
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f15, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f20, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
binvi x17, x20, 40
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f16, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x16, 16(x10)
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 8(x9)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x15, x18, (x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f14, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x14, x19, x20
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 8(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f16, f20, f13, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fminm.d f15, f17, f20
csrrs x15, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
subw x19, x14, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
bclr x15, x13, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f20, f15, f20, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x19, 16(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f14, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f16, f20, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
ctzw x13, x20
li x20, -1 # SDModel boundary_value: integer boundary operand
min x14, x20, x16
fmaxm.d f16, f17, f18
csrrs x17, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
bclr x17, x15, x15
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x15, x19, x20
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x20, rdn
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f15, f17, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
srlw x18, x20, x18
li x20, 1 # SDModel boundary_value: integer boundary operand
slli x20, x20, 57
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x15, x20, (x8)
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x15, 13(x12)
fence.i
li x13, 1 # SDModel boundary_value: integer boundary operand
ctzw x18, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f17, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x19
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x16, dyn
csrrs x18, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x15, x13
c.nop
fence.i
li x16, -1 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x16, x14
fence.i
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x17, x17, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w x18, x13, (x10)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x17, x15, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f14, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x17
csrrs x16, fflags, x0
fminm.d f13, f14, f16
csrrs x19, fflags, x0
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x19, x13, x20
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x18, x18, (x11)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 8(sp)
li x8, 2415919066
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x20, x18, (x8)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x14, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f17, f19, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmaxm.d f16, f16, f18
csrrs x17, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x13, x19, x13
li x19, 0 # SDModel boundary_value: integer boundary operand
maxu x15, x19, x17
c.ebreak
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 0(x8)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 0(x12)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x16, x19, x15
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x17, 1
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f16, f19, f15, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f13, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x18, x13, x20
li x11, 2415919041
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x16, x17, (x11)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 0(sp)
fminm.s f20, f14, f14
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x13, 3
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
cpop x15, x14
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x19, rdn
csrrs x15, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sext.h x19, x18
lui x15, 65536
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srli x15, 10
li x14, -1 # SDModel boundary_value: integer boundary operand
slli x15, x14, 2
li x15, 1 # SDModel boundary_value: integer boundary operand
binv x20, x15, x15
li x14, -1 # SDModel boundary_value: integer boundary operand
srai x20, x14, 3
li x14, -1 # SDModel boundary_value: integer boundary operand
sltu x15, x14, x20
li x17, -1 # SDModel boundary_value: integer boundary operand
sra x20, x17, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f13, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
c.add x19, x20
c.li x16, -29
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 16(sp)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.aq x19, x16, (x11)
li x10, 2415919053
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x18, x15, (x10)
c.li x20, 14
li x13, -1 # SDModel boundary_value: integer boundary operand
sltiu x20, x13, -681
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x15, x14, 26
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f17, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x17
csrrs x18, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x19
csrrs x19, fflags, x0
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x14, 15(x11)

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