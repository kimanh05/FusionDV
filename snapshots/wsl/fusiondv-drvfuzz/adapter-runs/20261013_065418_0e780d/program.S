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
li x13, 0xa86eadce19351f9a
li x14, 0x6c7844e7b273e35e
li x15, 0x96a19a4ac9090190
li x16, 0x1addc3e72e0790b8
li x17, 0x98dccb607b2a172
li x18, 0x2e83f3c7a5174590
li x19, 0x24be05d355577be3
li x20, 0xf2fba62aac52a24d
li x8, 0xa26237d51e15307d
fmv.d.x f13, x8
li x8, 0x836c132195df88c5
fmv.d.x f14, x8
li x8, 0x73dd87034e67c565
fmv.d.x f15, x8
li x8, 0xd855a9c81bf5395c
fmv.d.x f16, x8
li x8, 0x89fc3fc693232d6
fmv.d.x f17, x8
li x8, 0xed9d7f10ea241978
fmv.d.x f18, x8
li x8, 0xb86cdd729ccd5c80
fmv.d.x f19, x8
li x8, 0x2d5c8446cd269f4a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xdeb86dbaabf204fb
sd x10, 0(x9)
li x10, 0x2a32e79e49ee807
sd x10, 8(x9)
li x10, 0x6c05b2dda95fcbc
sd x10, 16(x9)
li x10, 0x25bd4d8efefbc6e0
sd x10, 24(x9)
li x10, 0x2373940b62c4547d
sd x10, 32(x9)
li x10, 0xaf7f5d4bca79222
sd x10, 40(x9)
li x10, 0x80116f6f87b30b84
sd x10, 48(x9)
li x10, 0x806fa47b725ac557
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x18, x16, 1228
fence.i
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x20, x20, x17
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x16, x17
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x18, x20, x17
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x16, x15
li x20, 1 # SDModel boundary_value: integer boundary operand
binvi x18, x20, 62
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
bset x18, x16, x13
fleq.d x13, f17, f16
csrrs x15, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x19, x15, (x8)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.aq x13, x19, (x10)
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x16, 7(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f18, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
srl x13, x20, x13
li x16, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x16, x19
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.aq x14, x15, (x10)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x14, x17, (x8)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x18, x14, (x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f17, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
addiw x19, x15, 1854
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x19, 4(x11)
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 16(x12)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x17, rmm
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4026528177 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4082739064 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f14, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bset x15, x20, x18
c.ebreak
fltq.d x13, f15, f15
csrrs x14, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x17, x18, x16
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f19, f18, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f18, f16, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
slli x20, x20, 11
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x20, x14, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f17, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
addw x17, x18, x20
li x19, 1 # SDModel boundary_value: integer boundary operand
c.slli x19, 36
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 8(sp)
li x16, 0 # SDModel boundary_value: integer boundary operand
bext x17, x16, x13
li x17, 1 # SDModel boundary_value: integer boundary operand
slli x18, x17, 36
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
fence.i
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x12)
li x15, 1 # SDModel boundary_value: integer boundary operand
sext.h x15, x15
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 16(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f19, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x15, x18, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f14, f16, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -3075252716746627884 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -8892418047653306294 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f18, f13, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
feq.d x16, f18, f18
csrrs x14, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x14, x16, x19
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 16(sp)
c.ebreak
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x19, x15, (x10)
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 9(x10)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x16, x20, (x10)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x17, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f19, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 3(x10)
csrrs x14, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srli x15, 6
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x19, x20
li x17, 1 # SDModel boundary_value: integer boundary operand
minu x14, x17, x14
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x17, x20, x17
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x13, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f15, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f18, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srai x15, 42
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 9(x12)
fence.i
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x9)
fli.s f14, 0.4375
csrrs x19, fflags, x0
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x14, 56
fminm.s f20, f20, f15
csrrs x18, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x17, x15, (x9)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x19, x19
fence.i
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x16, 0(x8)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x13, x17, (x10)
c.li x19, 5
li x14, 0 # SDModel boundary_value: integer boundary operand
slti x19, x14, 1628
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sll x17, x18, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f13, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f16, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x20, x17
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x11)
li x15, 1 # SDModel boundary_value: integer boundary operand
bset x15, x15, x17
fleq.d x18, f19, f16
csrrs x16, fflags, x0
fltq.d x13, f20, f15
csrrs x14, fflags, x0
fence.i
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x13, x14, (x8)
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x19, x13
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x13
csrrs x20, fflags, x0
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x16, 11(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x17
csrrs x15, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x15, x20, (x9)
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x13, 3(x9)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x13, x18, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f16, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f17, f18, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.tso
li x18, -9223372036854775808
li x18, 0 # SDModel boundary_value: integer boundary operand
csrrw x13, mcause, x18
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x19, x20, (x9)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x14, x14, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f19, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 0(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 16(x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f20, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f18, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x15, x16, 60
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x15, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f17, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x13, x16, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f17, f19, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919064
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x20, x18, (x12)
c.nop
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x20, dyn
csrrs x15, fflags, x0
flt.s x19, f14, f14
csrrs x16, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x15, x20, x13
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f15, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f14, f19, f16, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x11)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x14, 12
li x20, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x20, x18
li x20, 0 # SDModel boundary_value: integer boundary operand
ctzw x14, x20
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 8(x11)
fminm.s f18, f17, f20
csrrs x14, fflags, x0
csrrci x16, dcsr, 19
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x13, rtz
csrrs x14, fflags, x0
fleq.d x16, f18, f15
csrrs x13, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x14, x18, x13
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x16, x18, (x12)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x14, dyn
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.d x17, f17, f15
csrrs x13, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x13, x16, (x12)
c.nop
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f20, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
xori x19, x18, 1541
li x17, 1 # SDModel boundary_value: integer boundary operand
sh3add x20, x17, x14
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x18, x14, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmaxm.s f14, f17, f15
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
xor x17, x13, x16
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x17, 12(sp)
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x16, x19, x14
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.rl x13, x15, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f14, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
andi x18, x17, -1498
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
ori x19, x20, -1819
li x13, 0 # SDModel boundary_value: integer boundary operand
slli x19, x13, 20
fltq.d x17, f17, f17
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x16, x18
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x19, x13, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x16, 0 # SDModel boundary_value: integer boundary operand
orc.b x19, x16
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x13, x18
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x16, x18, 14
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x13, x13, 16
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x10)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x20, x15, x19
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x18, x19
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x19, x20, x16
li x14, 1 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 0(sp)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x17, x18, x18
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 9(x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f18, f13, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srli x14, 42
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x17, x14
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x14, rup
csrrs x13, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sra x16, x13, x17
li x9, 2415919033
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x14, x19, (x9)
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 9(x10)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x16, x17
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x13, x14
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x13, 48
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x14, 6
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x18, x16, x14
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x13
csrrs x20, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x14, x17, x20
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
or x17, x19, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f14, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x10)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mul x20, x13, x20
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x14, x14, (x8)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x20, x14, x18
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 16(x10)
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 2(x10)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x14, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f19, f15, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x17, x20, -1328
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f16, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x14, 13(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x13, x17
fmaxm.s f18, f16, f18
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f19, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x13, x16, 14
fleq.s x20, f19, f15
csrrs x20, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f20, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f17, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f14, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 8(sp)
li x19, 0 # SDModel boundary_value: integer boundary operand
c.slli x19, 63
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x10)
fmax.d f20, f20, f20
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f13, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmadd.d f14, f17, f13, f13, dyn
csrrs x16, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x15, x18, 0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
csrrsi x17, frm, 21
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f17, f19, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f14, f18, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f14, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f19, 16(x8)
csrrs x13, fflags, x0
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 13(x10)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x18, x13, x20
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
max x18, x15, x17
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x16
csrrs x18, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x17, x16, 12
li x11, 2415919056
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x18, x16, (x11)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x18, x18, 59
li x20, -1 # SDModel boundary_value: integer boundary operand
cpop x15, x20
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 5(x11)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x16, x20, 43
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x20, x15, (x9)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x15, x19, x18
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 5(x12)
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x15, 1(x9)
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x19, 12(x12)
fsgnjx.d f14, f19, f19
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x16, x18, x17
li x18, 1 # SDModel boundary_value: integer boundary operand
mulhu x17, x18, x14
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x20, rne
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x16, x14, x15
fence.i
fmaxm.s f19, f20, f17
csrrs x13, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x20
csrrs x17, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x15, x16, 4
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x13
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f20, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fadd.d f17, f16, f16, rup
csrrs x15, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x15, x18, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f16, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x17, x16, x14
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add.uw x13, x18, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f15, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
bclr x14, x18, x15
fmaxm.d f13, f18, f13
csrrs x14, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
add x16, x19, x13
fmin.d f17, f20, f20
csrrs x17, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x15, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x13, x15
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x17, 33
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x16, x16, x19
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x17, 2(x9)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x15, x17, x14
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x17, rup
csrrs x13, fflags, x0
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x17, 12(x9)
fence.i
li x20, 1 # SDModel boundary_value: integer boundary operand
sh3add.uw x17, x20, x14
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x19, rne
csrrs x16, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sltiu x20, x19, 1605
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f19, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f13, f15, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x15, x16, (x11)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x14, x14, (x9)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x13, x13, (x11)
li x16, 0 # SDModel boundary_value: integer boundary operand
sext.b x15, x16
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x17, x14, 150
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f16, f17, f19, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x18, x19, -1187
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -7032382739859784961 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f16, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x13, x15, (x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f20, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 1615528269605156639
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x20, mtval2, x16
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x15, x18, -247
c.nop
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 8(x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f17, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -5382949407803469405 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f13, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 15(x10)
fli.d f20, 0x1.0p-7
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sh2add x18, x13, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x15, x14, 39
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x16, x16
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x18, x14, x19
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f15, f16, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.s f19, 0.5
csrrs x17, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x16, x16, 18
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x18, x15, 8
li x16, 0 # SDModel boundary_value: integer boundary operand
sraw x15, x16, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x15, 16(sp)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
minu x16, x13, x18
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x13, x18
fmaxm.s f19, f16, f15
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f19, f18, f16, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x19, x15, x13
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 15(x9)
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
bset x19, x13, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f15, f17, f15, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x15, x13, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f14, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.rl x17, x18, (x8)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x18, 31
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 8(x12)
fli.s f15, 32768.0
csrrs x14, fflags, x0
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 12(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f17, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 6380130915943250176 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 5393839142200220575 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f19, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f20, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x14, x14, x14
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x18, x17, 36
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
subw x18, x19, x16
li x12, 2415919046
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x19, x16, (x12)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x17, x20
li x18, 0 # SDModel boundary_value: integer boundary operand
binv x16, x18, x13
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x15, 7(x11)
fmaxm.s f14, f20, f14
csrrs x13, fflags, x0
c.ebreak
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f13, f19, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x14, x16, (x12)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x14, x16, x15
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x16, 22
fleq.d x14, f14, f13
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x10)
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x13, 27
fmadd.s f13, f15, f15, f18, dyn
csrrs x16, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add x20, x17, x17
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 16(x10)
csrrs x15, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
subw x17, x17, x13
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x19, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f13, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x18, x16, (x10)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x17, 0(x8)
fminm.s f14, f19, f15
csrrs x18, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x16, dyn
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpop x13, x15
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x13, x18, x19
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.rl x15, x13, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x20, x15
li x20, 1 # SDModel boundary_value: integer boundary operand
clz x13, x20
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x15, dyn
csrrs x20, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x16, x18
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x13, x16, (x10)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f17, f14, f16, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f17, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmin.s f13, f20, f20
csrrs x18, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f20, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f16, f14, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x18, 16(x9)
li x16, 1 # SDModel boundary_value: integer boundary operand
sra x14, x16, x13
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x13, x16
li x13, 0 # SDModel boundary_value: integer boundary operand
add x14, x13, x20
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x19, x19, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919068
li x17, -1 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x17, x19, (x8)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
slti x20, x15, 1374
fleq.s x17, f17, f14
csrrs x15, fflags, x0
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 10(x10)
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f13, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
slli x19, x13, 34
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 4(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f13, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
lui x17, 663552
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x18, x14, (x12)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f19, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x14, x13
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x18, rne
csrrs x16, fflags, x0
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x20, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x16, x17
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x17, x13
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x16, 0(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f20, f14, f20, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x17, x20, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x15, x14
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f17, f14, f13, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x17, x19, 641
li x8, 2415919056
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x15, x13, (x8)
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 13(x9)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x16, x17, (x12)
li x10, 2415919038
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x20, x16, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x15, x14, 31
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x15, 10(x10)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x15, x20, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f14, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
srli x14, x13, 35
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x20, rmm
csrrs x18, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x18, x13
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
bclr x19, x14, x16
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x20, 9(x12)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x18, x13
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x20, x16, 39
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f20, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x15, x20, 31
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f20, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 4(x10)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x19
csrrs x13, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x18, x14
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f14, f18, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 3(x10)
csrrs x15, fflags, x0
fmadd.d f15, f15, f15, f13, rdn
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f14, f19, f16, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x19, rne
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f20, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x19, x14, x15
li x11, 2415919050
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x15, x19, (x11)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
or x14, x19, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x16, x20, (x9)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x15, x18, x19
fltq.d x13, f14, f20
csrrs x15, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x13, x14
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x19, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x15, x15, 54
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f18, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x13, 18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.rl x17, x14, (x10)
fence.i
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x17, x15, (x9)
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x15, x20, 1285
fmin.s f17, f17, f17
csrrs x15, fflags, x0
fence o, irw
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 7(x10)
csrrs x16, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x19, rtz
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f17, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x16, x13, x18
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x15
csrrs x15, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f15, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x15, x16, (x12)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x14, x20
li x13, 1 # SDModel boundary_value: integer boundary operand
c.mv x16, x13
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x18, x19
li x13, 0 # SDModel boundary_value: integer boundary operand
add x13, x13, x13
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x18, x13
fence w, i
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
subw x17, x17, x20
fminm.s f15, f14, f17
csrrs x19, fflags, x0
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 3(x12)
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f13, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.aq x16, x15, (x9)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x14, x17, x18
li x15, -1 # SDModel boundary_value: integer boundary operand
ori x13, x15, -946
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x18, rtz
csrrs x17, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x14, rup
csrrs x18, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
slliw x14, x20, 24
li x20, -1 # SDModel boundary_value: integer boundary operand
bexti x14, x20, 36
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f18, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f16, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 4(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f17, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
slt x14, x16, x14
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x18, 16(sp)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x13, x13, x20
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 3(x11)
li x15, -1 # SDModel boundary_value: integer boundary operand
subw x17, x15, x19
li x8, 2415919057
li x14, 1 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x14, x14, (x8)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x19, x17, 5
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f19, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f14, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
max x18, x14, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f16, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f14, f15, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x15, rdn
csrrs x14, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x15, -10
li x19, 1 # SDModel boundary_value: integer boundary operand
and x15, x19, x14
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x13, x17, 1231
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
bset x14, x20, x20
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x20, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f18, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x15, x16, (x10)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
xor x15, x13, x18
li x18, 0 # SDModel boundary_value: integer boundary operand
slt x16, x18, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f20, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x18, x17, (x9)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x15, x15, (x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f15, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
c.addi x17, 28
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x20, 16(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f16, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrsi x16, mscratch, 18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4073542612 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 752793135 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f19, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x14, x20, (x8)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
max x14, x13, x15
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x13, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f20, f18, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x18, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f19, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 16(sp)
fence.i
fli.d f18, inf
csrrs x14, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x16, x17, (x9)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x18, x14, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x14, 15
li x15, 1 # SDModel boundary_value: integer boundary operand
slliw x19, x15, 2
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x14, 63
c.li x18, 5
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 3434048701 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f15, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.tso
csrrci x20, cycle, 28
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f19, 2(x11)
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x19, x14, x15
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x19, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f19, f13, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x18, rdn
csrrs x20, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x16, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f17, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnjx.d f17, f18, f18
csrrs x13, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
clz x15, x20
c.lui x20, 0x1c
fltq.s x13, f19, f20
csrrs x14, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
clz x15, x15
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
min x14, x14, x15
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
min x17, x16, x13
li x16, -1 # SDModel boundary_value: integer boundary operand
mulhsu x18, x16, x13
li x20, -1 # SDModel boundary_value: integer boundary operand
andi x20, x20, -188
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x14, rne
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f19, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
bclr x16, x14, x16
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 12(x12)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x19, x13, x18
fence.i
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f19, 6(x9)
csrrs x16, fflags, x0
fence iorw, ow
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sub x18, x18, x18
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x20, x16
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x17, x16, -990
fmsub.s f19, f15, f15, f13, dyn
csrrs x20, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x14, x18, x19
li x15, -6746791160171470449
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x14, dscratch0, x15
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x17, x15, x20
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x18, x13, x16
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x13, x16, 26
li x16, -1 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
fmaxm.d f15, f19, f18
csrrs x14, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f19, 0(x9)
csrrs x14, fflags, x0
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 15(x8)
csrrs x13, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x20, -23
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x18, 9(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f19, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x13, x16, x18
fltq.d x17, f17, f15
csrrs x17, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srli x14, x16, 53
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x14, x19
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f17, f13, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmaxm.s f20, f13, f19
csrrs x16, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x9)
fleq.s x15, f15, f14
csrrs x20, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x17, x13, x16
c.nop
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f13, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x14, x19, 0
fminm.s f13, f20, f20
csrrs x14, fflags, x0
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x14, x19
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x14, dyn
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f19, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f15, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x13, x15, (x10)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x14, x16, x16
li x20, 1 # SDModel boundary_value: integer boundary operand
srli x18, x20, 34
c.li x17, -6
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
ori x16, x18, 172
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 15(x11)
csrrs x18, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x19, x17
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x15, x15, x13
fli.d f19, 0.625
csrrs x13, fflags, x0
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x17, 6(x11)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
ori x18, x15, 1354
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x18, x19
fltq.d x15, f19, f14
csrrs x13, fflags, x0
fence.i
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 6(x12)
csrrs x14, fflags, x0
li x15, -7934668727125690829
li x15, -1 # SDModel boundary_value: integer boundary operand
csrrc x13, mscratch, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f13, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919044
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x14, x19, (x9)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x15, x18, x14
fmaxm.s f16, f14, f14
csrrs x14, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x18, x15
fence.i
fsgnjx.d f15, f18, f18
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x13, x16, x14
fnmsub.s f16, f13, f13, f16, dyn
csrrs x16, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x18, 0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x20, x20, x17
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x19, x20, -1539
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x18, x13, x17
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 2(x10)
csrrs x19, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x18, x14, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f18, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.d x16, f16, f16
csrrs x19, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x13, x14, (x11)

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