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
li x13, 0x3fd37e08f8bfb0e2
li x14, 0x5174e05fc82c31b3
li x15, 0xf41b1fa2bca302f7
li x16, 0xe448855cbf8f7d5c
li x17, 0x797718fc5d02bade
li x18, 0xa2affe87a18e6ea7
li x19, 0x66b2c07166cd69ca
li x20, 0x6441299237ee5e05
li x8, 0xb76e66ba71a14045
fmv.d.x f13, x8
li x8, 0xddde0374e4ebd90e
fmv.d.x f14, x8
li x8, 0x5d12b613b5a77ba6
fmv.d.x f15, x8
li x8, 0x4ef31cb629af4889
fmv.d.x f16, x8
li x8, 0x50187b622223dede
fmv.d.x f17, x8
li x8, 0x2c296f8dd9ed13b8
fmv.d.x f18, x8
li x8, 0x381c26b37efd81a9
fmv.d.x f19, x8
li x8, 0x45c8d38f4d0af86
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x45b7a37ef8552d
sd x10, 0(x9)
li x10, 0xd7a1042840afae72
sd x10, 8(x9)
li x10, 0x20414d48169ba93f
sd x10, 16(x9)
li x10, 0x6a8aadb5a9c060bd
sd x10, 24(x9)
li x10, 0x85e0a1352b3c7489
sd x10, 32(x9)
li x10, 0x4dad4a1dbca1a33d
sd x10, 40(x9)
li x10, 0x4501833642578b97
sd x10, 48(x9)
li x10, 0x234633b12a226608
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 9(x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f14, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x18, 0 # SDModel boundary_value: integer boundary operand
sh2add x16, x18, x13
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x20, x14, x18
li x12, 2415919054
li x19, -1 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x19, x20, (x12)
fence.tso
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x15, x15
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f13, f20, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x19, dyn
csrrs x18, fflags, x0
fltq.s x20, f20, f18
csrrs x14, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
binv x15, x15, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sltiu x20, x15, -1406
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x20, rmm
csrrs x20, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
slt x17, x16, x20
fltq.s x16, f14, f15
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f15, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x15, x17, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
or x16, x13, x19
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x15, 22
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x15, x16
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x15, x18, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x13, x13, (x8)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 0(x9)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
slli x13, x16, 15
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x20, x16
fence ow, ow
li x13, 0 # SDModel boundary_value: integer boundary operand
c.andi x13, 1
fence.i
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x15, 9(x10)
li x19, 1 # SDModel boundary_value: integer boundary operand
srai x19, x19, 59
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x15, x19, (x11)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d x14, x20, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f15, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x19, 1(x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f17, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x13, x13
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add x17, x17, x13
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x17, rne
csrrs x19, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
max x17, x19, x13
fminm.d f13, f18, f17
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x14, rtz
csrrs x17, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srl x14, x19, x18
feq.s x15, f17, f17
csrrs x20, fflags, x0
fadd.d f18, f17, f17, rtz
csrrs x16, fflags, x0
fli.d f13, 16.0
csrrs x19, fflags, x0
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f17, 12(x12)
csrrs x15, fflags, x0
fli.s f20, 32768.0
csrrs x17, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x20, x15, x15
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x20, x20, (x11)
flt.s x18, f20, f20
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x14, 32
li x18, 1 # SDModel boundary_value: integer boundary operand
sll x15, x18, x13
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f17, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f19, f14, f20, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
sll x16, x14, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f14, f19, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x18, dyn
csrrs x20, fflags, x0
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 12(x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f14, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x14, x19
li x12, 2415919054
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x14, x18, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f17, f20, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x18, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f14, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x17, x18, (x11)
li x17, 0 # SDModel boundary_value: integer boundary operand
ori x16, x17, 963
li x17, 1 # SDModel boundary_value: integer boundary operand
c.addiw x17, -9
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x13, x15, (x10)
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f18, 11(x9)
csrrs x17, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x17, 8(x9)
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 15(x10)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x19, x20, -1129
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x16, x15, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x17, x17
li x10, 2415919034
li x18, 0 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x18, x19, (x10)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 8(sp)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x15, dyn
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 11(x12)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f20, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x16, x13
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
and x19, x20, x19
li x17, 4144508332015370709
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x19, dscratch1, x17
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 4(sp)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x16, x14, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f19, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrwi x15, mtval2, 3
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
sraw x15, x17, x15
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
bext x18, x13, x18
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x14, x15, x19
li x17, 1 # SDModel boundary_value: integer boundary operand
srai x13, x17, 12
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x19, 12(x11)
li x16, -1 # SDModel boundary_value: integer boundary operand
binv x15, x16, x20
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f19, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x13, x15
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x17, rdn
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srai x14, 52
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x20, x15, 49
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.aq x15, x17, (x12)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x18, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
mulhsu x17, x17, x13
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x13, 48
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x19, x19
li x20, 1 # SDModel boundary_value: integer boundary operand
bclri x13, x20, 19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f16, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x20, x19, (x11)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.slli x14, 10
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 4(x10)
fence.i
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f17, 2(x10)
csrrs x18, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x18, x19
li x14, 0 # SDModel boundary_value: integer boundary operand
max x18, x14, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1313683957914120604 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4811199117544120097 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f13, f18, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f14, f13, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x15, dyn
csrrs x17, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f15, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f18, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
xori x17, x15, 2014
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f13, f14, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
c.ebreak
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f20, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 0(x10)
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f17, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.lui x20, 0xffffc
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f13, f16, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x18, x13, 63
li x14, 0 # SDModel boundary_value: integer boundary operand
ctz x14, x14
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x19, dyn
csrrs x14, fflags, x0
fence.tso
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x19, x20, (x11)
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 8(x12)
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f15, f17, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x18, x19, x20
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x18, x13, (x12)
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x14, 16(sp)
fleq.s x20, f18, f14
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsub.s f13, f20, f20, rmm
csrrs x13, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
sllw x19, x17, x16
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f19, 11(x9)
csrrs x15, fflags, x0
fence.i
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binv x16, x17, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f17, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
sh3add x16, x14, x19
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 4(x9)
fminm.s f19, f18, f19
csrrs x18, fflags, x0
c.li x18, -31
fli.s f13, 3.0
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f14, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x13, x17, 18
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x16, x15, x14
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x17, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f18, f19, f14, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
addi x19, x20, 1646
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x16, x19
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x13
csrrs x17, fflags, x0
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x20, 13(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
clz x14, x19
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x16, x16, x17
li x13, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x13, x16
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f19, 14(x11)
csrrs x17, fflags, x0
fence.i
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x20, x16
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
bclr x14, x16, x17
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x13, 15(x9)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x15, x15, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f14, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 2(x9)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x16, x13
fltq.d x20, f16, f13
csrrs x15, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x13, -12
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f17, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x16, x16, x19
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x17, x19
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x18, x18, x20
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x18, x16, 45
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f14, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x15, x18, x14
c.lui x18, 0x17
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x18, 1(x10)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x16, x20, x14
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 1(x11)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
addw x18, x16, x20
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x16, x13, x17
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x17, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f16, f13, f20, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.d f14, f17, f15
csrrs x17, fflags, x0
fnmadd.d f19, f14, f14, f13, rdn
csrrs x18, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x17, x18, 23
feq.d x16, f20, f20
csrrs x20, fflags, x0
fminm.d f18, f14, f17
csrrs x20, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x14, x20, x20
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.rl x15, x17, (x8)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x20, x13, x18
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x19, x17, x18
li x20, 0 # SDModel boundary_value: integer boundary operand
bset x20, x20, x13
fence.tso
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
add x20, x14, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctzw x13, x14
fli.s f17, 0x1.0p-7
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f16, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
cpop x16, x16
fmaxm.s f13, f14, f13
csrrs x20, fflags, x0
lui x18, 499712
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f18, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x16, x17
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x19, 12(x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f17, f19, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fli.d f20, 2.0
csrrs x18, fflags, x0
c.ebreak
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f13, 2(x12)
csrrs x15, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x12)
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x18, x16
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x13, x14, (x11)
li x9, 2415919039
li x13, 1 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x13, x18, (x9)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
ctzw x14, x19
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 12(x12)
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f19, f20, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x14, x17
li x17, 5561069928922639483
li x17, 0 # SDModel boundary_value: integer boundary operand
csrrw x16, mtval2, x17
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpop x17, x17
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x14, x20, (x8)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x14, x15, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f17, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmul.d f15, f14, f14, rne
csrrs x16, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x14, x20, x15
li x18, 0 # SDModel boundary_value: integer boundary operand
andi x18, x18, 1446
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x15, 40
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f14, f15, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x13, x17, -829
li x10, 2415919043
li x20, -1 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x20, x15, (x10)
li x13, -8206906504761906407
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x13, mtval, x13
li x14, 1 # SDModel boundary_value: integer boundary operand
c.andi x14, -27
c.nop
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x18, x16
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x13
csrrs x15, fflags, x0
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x17, x14
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x17, x18, (x11)
fli.d f13, 0x1.0p-3
csrrs x13, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
and x17, x19, x14
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x16
csrrs x14, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f19, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
srl x15, x14, x20
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f14, f13, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x18, x18, (x10)
li x14, 0 # SDModel boundary_value: integer boundary operand
sltiu x18, x14, -501
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x15, x14, (x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f17, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x16, 8
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x13, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sraw x15, x13, x16
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x18, x20, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.d f17, f17, f17
csrrs x17, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x13, x14, x16
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x20, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f16, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 8(sp)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x16, x18, x13
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x17, 14(x11)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x15, x18, 0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
subw x13, x16, x15
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x18, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f20, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x19, x15
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x10)
fence.i
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x16, x19, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f14, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fmax.s f16, f13, f13
csrrs x17, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.rl x15, x20, (x8)
lui x20, 688128
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x15, x17, x18
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 7(x11)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x14, x20, 12
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f19, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f14, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmaxm.d f14, f13, f17
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.d f20, f20, f19
csrrs x18, fflags, x0
fmsub.s f16, f20, f17, f17, dyn
csrrs x20, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x15, 15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
or x16, x17, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3093235899090624758 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 3408722899701356652 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f19, f17, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f15, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x19, x15, x20
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x19, x20, (x9)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
and x18, x15, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x15, 2
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
ori x17, x18, 894
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add x17, x18, x19
li x16, -1 # SDModel boundary_value: integer boundary operand
xori x14, x16, -1771
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 9(x10)
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f14, 16(x8)
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x20, x13, x18
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x19, x16
li x10, 2415919032
li x13, 0 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x13, x15, (x10)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x13
csrrs x14, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x15, x16, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f19, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x13, rtz
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x20, -1 # SDModel boundary_value: integer boundary operand
c.mv x15, x20
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x19, x13, -1355
fleq.d x16, f16, f13
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f15, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x17, x17, (x10)
li x14, 0 # SDModel boundary_value: integer boundary operand
binvi x13, x14, 37
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 8(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f19, f13, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x20, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f14, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
bclr x14, x16, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x8)
li x19, 0 # SDModel boundary_value: integer boundary operand
add.uw x17, x19, x19
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x13, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 9(x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f20, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x14, x16, (x10)
li x20, -7375879656897589644
li x20, 0 # SDModel boundary_value: integer boundary operand
csrrs x14, cycle, x20
fnmadd.s f15, f13, f13, f19, rdn
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f20, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
orc.b x16, x17
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
ctz x17, x14
fence.i
lui x20, 905216
feq.d x15, f14, f14
csrrs x15, fflags, x0
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x16, 13(x8)
fli.d f14, 1.25
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f16, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.d f13, f20, f15
csrrs x17, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x17, x13, 60
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 4(sp)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x16, 26
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
clz x19, x19
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x20, x19
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x18, x14, 1533
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 0(x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f15, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
addi x17, x14, -1592
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 12(x10)
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 12(x9)
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x13, rmm
csrrs x19, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x18, x17, 55
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 8(x8)
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 1(x8)
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 8(x12)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x20, x20
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x14, x16
c.nop
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 9(x12)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x20, -1
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x18, 16(sp)
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 8(x12)
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x17, x17, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f15, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x19, x18, 51
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x20, x17, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f18, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x18, x14, 6
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f14, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
maxu x18, x19, x18
li x17, 0 # SDModel boundary_value: integer boundary operand
bseti x17, x17, 9
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x18, x13, (x9)
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x16, 13(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f19, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
slti x18, x13, -1996
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 0(x11)
fltq.d x19, f14, f18
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srl x17, x14, x19
csrrwi x14, dscratch0, 24
li x20, 1 # SDModel boundary_value: integer boundary operand
sraw x14, x20, x15
c.nop
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x13, x17, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f14, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmaxm.d f18, f16, f15
csrrs x13, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
cpopw x13, x19
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 8(sp)
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x13, x17, (x10)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x19, x16, (x8)
fmadd.s f20, f19, f20, f20, rdn
csrrs x16, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x13, x16, x13
fminm.s f15, f19, f15
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x15, x14
fli.d f15, 1.0
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.d f15, f14, f13
csrrs x15, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
minu x16, x14, x14
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x13, x18, 1
li x18, 1 # SDModel boundary_value: integer boundary operand
mul x18, x18, x16
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x13, x14, x16
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x19, x19, (x10)
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f13, f19, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x17, x17, x20
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x18, x16, 14
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctzw x18, x20
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f20, f18, f14, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence r, ir
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 12(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f17, f20, f16, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
add x19, x18, x18
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.aq x17, x15, (x8)
li x12, 2415919070
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x19, x18, (x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f19, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
bseti x13, x15, 57
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f18, f20, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 8683730420837143467 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f15, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
mulhsu x13, x18, x20
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 0(x11)
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f18, f17, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x20, x15, 1501
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x13, x13, 1002
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 11(x12)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
minu x16, x19, x17
li x16, -1 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x16, x20
li x20, 0 # SDModel boundary_value: integer boundary operand
slt x16, x20, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f14, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x18, x20, (x10)
fmsub.s f20, f13, f16, f16, rtz
csrrs x16, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x19, x16
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.aq x13, x17, (x10)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.andi x15, 24
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2409773688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1922174205 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f16, f17, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.d f18, f13, f18
csrrs x17, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x13, x16, 43
fmadd.d f18, f18, f18, f18, rmm
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f17, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
c.li x16, 7
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x13, x13, (x10)
li x9, 2415919042
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x17, x13, (x9)
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addiw x13, 2
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x20, 0(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 3(x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f19, f20, f13, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f13, f15, f19, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x13
csrrs x16, fflags, x0
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x16, x17, x18
li x12, 2415919045
li x17, -1 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x17, x13, (x12)
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f17, 11(x8)
csrrs x15, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sh2add x16, x20, x13
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x18, dyn
csrrs x20, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 8(x9)
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x19, x19
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f20, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x14, x14
c.ebreak
li x18, 6745357478293639946
li x18, 1 # SDModel boundary_value: integer boundary operand
csrrs x18, instret, x18
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f18, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x16, x17, 9
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x19
csrrs x17, fflags, x0
fli.d f20, 0.75
csrrs x19, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
bset x13, x20, x15
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x13, x18, x17
li x17, -1 # SDModel boundary_value: integer boundary operand
orc.b x19, x17
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x14, x14, -1352
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f18, f16, f17, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x13, 8
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 7(x8)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x14, 23
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f16, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
maxu x14, x20, x17
fminm.d f16, f20, f16
csrrs x17, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x20, x20, (x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3751642508 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4151555871 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f14, f18, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x18, x18
c.ebreak
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x13, 38
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x17, 13
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x20, dyn
csrrs x16, fflags, x0
c.nop
li x14, -1 # SDModel boundary_value: integer boundary operand
mul x14, x14, x14
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x14, 6(x11)
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x17, 8(x11)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x14, x13, -1815
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x18, x14, (x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f19, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x18, 13
fli.s f20, 1.0
csrrs x19, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x16, x16
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x16, x19
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x14, x13, 15
li x15, -1 # SDModel boundary_value: integer boundary operand
binv x16, x15, x14
fminm.d f13, f17, f16
csrrs x15, fflags, x0
fence.i
feq.s x20, f18, f18
csrrs x18, fflags, x0
fmaxm.s f19, f18, f17
csrrs x13, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x17, x20, (x10)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
orc.b x14, x20
fminm.d f16, f19, f16
csrrs x18, fflags, x0
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 3(x10)
li x15, 0 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x18, 0 # SDModel boundary_value: integer boundary operand
bext x15, x18, x17
fli.s f14, 3.0
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.d f19, f20, f16
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x11)
li x15, 0 # SDModel boundary_value: integer boundary operand
sh1add x20, x15, x13
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x13, x15, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f19, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clzw x19, x17
li x8, 2415919038
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x19, x13, (x8)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x13, dyn
csrrs x19, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f16, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x19, x15, 54
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.rl x16, x20, (x12)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x16, x16, 1845
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f17, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
ctzw x15, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f13, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x18
csrrs x15, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.aq x18, x14, (x11)
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 12(sp)
li x16, 1 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x16, x15
li x17, -1 # SDModel boundary_value: integer boundary operand
slli x14, x17, 25
li x19, 0 # SDModel boundary_value: integer boundary operand
mul x13, x19, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f15, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x17, dyn
csrrs x14, fflags, x0
li x9, 2415919042
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x17, x15, (x9)
li x15, 1 # SDModel boundary_value: integer boundary operand
sext.b x16, x15
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x15, x16, -1773
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x18, dyn
csrrs x18, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x14, x18, x17
csrrwi x17, mtval2, 11
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x14, 35
li x14, 0 # SDModel boundary_value: integer boundary operand
orc.b x14, x14
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x13, x15, x19
li x14, 0 # SDModel boundary_value: integer boundary operand
slliw x19, x14, 26
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f20, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 4(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x14, x13
fli.d f15, 8.0
csrrs x16, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x16, x16, x15
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x15, x17, x19
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x14, x18, x15
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.aq x20, x13, (x8)
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x15, 0(sp)
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x16, 12(x10)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x19, x15, x13
fence.tso
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x17, x16
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x19, x19, 1253
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f13, f17, f13, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 16(sp)
li x18, 0 # SDModel boundary_value: integer boundary operand
ctz x13, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f13, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
andi x20, x18, 934
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x18, 14(x12)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 16(sp)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x17, x15, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f14, f16, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x14, x14, (x8)
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 12(x9)
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x20, 5(x10)
li x16, 0 # SDModel boundary_value: integer boundary operand
orc.b x15, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f20, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.li x14, 2
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x17, x20, 21
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x15, x13, (x9)
li x13, 1 # SDModel boundary_value: integer boundary operand
c.andi x13, 27
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 6(x8)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x13, x18, (x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f16, f14, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w x19, x18, (x9)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x13, dyn
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f14, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x16, x20
c.nop
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f14, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f15, 9(x12)
csrrs x18, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x20, x18, x19
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x15
csrrs x16, fflags, x0
fnmadd.d f18, f13, f14, f14, dyn
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f20, f18, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.li x14, -16
fltq.s x18, f15, f17
csrrs x20, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x17, x18, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f14, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x19, 52
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f16, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f13, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x20, 2
li x19, 1 # SDModel boundary_value: integer boundary operand
sh3add x19, x19, x18
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x14, x17, x14
li x8, 2415919064
li x19, 1 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x19, x16, (x8)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x13, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f16, f20, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f15, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0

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