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
li x13, 0xabfeb8e0727c8f40
li x14, 0x78da826d4a6e808f
li x15, 0xc9c8fa10e73e5a43
li x16, 0x5007a85f7f3589dd
li x17, 0x8d623b66dcfc841f
li x18, 0xae2b06f72add6eb8
li x19, 0x746d60939d5e9ed2
li x20, 0xde5f4c574de0c014
li x8, 0x8d3f6e3de5786339
fmv.d.x f13, x8
li x8, 0xf1880a1ed13ecb1c
fmv.d.x f14, x8
li x8, 0xad07f207db2d2d5e
fmv.d.x f15, x8
li x8, 0x7788b87c712915fa
fmv.d.x f16, x8
li x8, 0x777b19356aabcb06
fmv.d.x f17, x8
li x8, 0xc35f575523c7bdfc
fmv.d.x f18, x8
li x8, 0x4145c7f14f997682
fmv.d.x f19, x8
li x8, 0x47a8c05dabebdbce
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x801ac1c8c33e3c94
sd x10, 0(x9)
li x10, 0x40c9d02d2bb36c83
sd x10, 8(x9)
li x10, 0xdf42e5879ba73f6c
sd x10, 16(x9)
li x10, 0x5c523f82e65b1db0
sd x10, 24(x9)
li x10, 0x3db0efe57df4b867
sd x10, 32(x9)
li x10, 0x412ab724c29ae114
sd x10, 40(x9)
li x10, 0x47391424d659eada
sd x10, 48(x9)
li x10, 0xe3a9cd7f9572a361
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x14, x16, (x9)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x19, x16, (x11)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
fence.i
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sra x18, x16, x17
fminm.s f15, f19, f15
csrrs x19, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
slti x14, x13, 1948
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x14, x14
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x20, x13, 6
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x15, x18, x16
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x17
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x9)
li x16, 0 # SDModel boundary_value: integer boundary operand
mulh x20, x16, x14
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x18, 4(sp)
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f18, 15(x8)
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f15, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 8(x10)
fleq.s x16, f20, f13
csrrs x18, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
cpop x18, x13
fsub.d f15, f13, f13, dyn
csrrs x20, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 8(x8)
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f18, f20, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x16, x16
feq.s x20, f15, f15
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f16, f15, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x14, 3
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x15, dyn
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x15, x18, 63
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -4224073141274604067 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2474391005246766341 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f17, f15, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f18, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
bseti x13, x19, 51
li x15, 0 # SDModel boundary_value: integer boundary operand
addw x17, x15, x18
fminm.s f15, f15, f16
csrrs x15, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x20, x19, 1224
c.ebreak
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 3288872349223349413 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f14, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x16, x18, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x16, x13
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f13, f16, f20, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f13, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fleq.s x16, f17, f16
csrrs x16, fflags, x0
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x15, rdn
csrrs x18, fflags, x0
fence.i
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f20, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x19, 6(x9)
fltq.d x15, f16, f13
csrrs x19, fflags, x0
c.li x14, 8
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x15, x18
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addi x15, -1
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sll x20, x18, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 606082485 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 603824023 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f14, f18, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x17, x15
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x18, rtz
csrrs x19, fflags, x0
li x10, 2415919036
li x19, 1 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x19, x15, (x10)
fleq.d x16, f20, f19
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x16, x13, x18
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x13, x14, x17
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 3113482208 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f19, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
lui x18, 188416
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x20, x19, x18
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 4(sp)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x16, x20
fli.s f16, 8.0
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x17, x14, (x10)
c.li x14, -18
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sra x15, x14, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 6(x11)
fence.tso
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x20, x15, 14
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctzw x20, x16
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x15, x17, 39
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x16, -25
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x19, x15
fmaxm.d f19, f16, f19
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f16, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x14, x20
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x14, rdn
csrrs x18, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x15, x15, (x8)
flt.s x20, f17, f17
csrrs x16, fflags, x0
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x17, 9(x9)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x20, x14, (x10)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x14, 35
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x20, x20
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x13, 6(x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f18, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x13, x17, 27
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x18, x18, x13
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x17, x15, 53
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x15, 6
fle.d x19, f15, f15
csrrs x17, fflags, x0
fleq.d x19, f13, f17
csrrs x15, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x20
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f16, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x13
csrrs x14, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x19, rdn
csrrs x14, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
ori x14, x18, 262
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x13, x13
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x17, x13, (x11)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f19, f14, f17, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 16(x10)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.rl x13, x13, (x9)
li x19, 1 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x19, x14
li x17, 1 # SDModel boundary_value: integer boundary operand
sh3add x16, x17, x18
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x19, rup
csrrs x13, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 12(sp)
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 13(x11)
csrrs x18, fflags, x0
li x16, 6082320975243596450
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrw x14, time, x16
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
slti x19, x20, -56
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x14
csrrs x19, fflags, x0
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
c.and x14, x14
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x17, x13, -1300
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x14, x14, x19
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 14(x9)
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f14, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 10(x10)
li x16, 1 # SDModel boundary_value: integer boundary operand
c.mv x13, x16
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x16, x13
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.aq x18, x14, (x11)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x19, x14, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f20, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 12(x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f17, f13, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
sh3add.uw x17, x18, x16
li x16, 1 # SDModel boundary_value: integer boundary operand
mulhsu x16, x16, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f16, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
clz x17, x20
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 4(x8)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
bset x20, x15, x15
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
bset x15, x19, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x20, x19
fminm.s f18, f15, f14
csrrs x20, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.aq x20, x15, (x10)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
binv x20, x19, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x20, x17
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x19, rtz
csrrs x20, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x13, 29
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f16, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x20, x20, x19
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 0(x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f19, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.aq x20, x13, (x8)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x16, x20
c.li x18, 9
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f18, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919064
li x14, 0 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x14, x18, (x9)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x15, x18, (x9)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x20, x18, -1708
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f17, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x20, x19, 40
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
xor x20, x17, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f14, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f15, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x19, x19, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f19, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x14, x14, x19
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x8)
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 5(x12)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 16(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f15, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f14, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 16(x9)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x16, x15
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x15, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f13, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x15, 2
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x18, 3(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x19, rmm
csrrs x14, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x14, x15
li x19, -1 # SDModel boundary_value: integer boundary operand
slli x17, x19, 17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f14, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 16(x8)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.andi x14, 28
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x16, x14, x16
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x13, x13, x19
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.aq x14, x13, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f20, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f15, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
c.li x14, 23
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 544016370 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f19, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x16, x19, 2
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x20, x19, x13
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x15, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
min x13, x15, x13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
and x18, x13, x16
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x17, x17
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 10(x10)
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
addw x17, x14, x16
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 7(x12)
csrrs x13, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x15, x20, 9
fmaxm.s f20, f19, f14
csrrs x18, fflags, x0
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x14, 13(x9)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x17, x20
li x13, 1 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f14, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 5(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x20, rmm
csrrs x16, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
addiw x17, x17, 519
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x20, x15
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x14, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
sext.b x16, x14
c.nop
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x14, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f14, f19, f15, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.andi x13, -9
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x14, x15, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x16, x15, x18
li x16, -1 # SDModel boundary_value: integer boundary operand
slliw x17, x16, 6
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x19, x17, x17
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x20, x15, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f20, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sll x13, x16, x19
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x16, x16
li x13, 0 # SDModel boundary_value: integer boundary operand
bext x13, x13, x17
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x15, 13(x12)
fleq.d x19, f14, f14
csrrs x19, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x20, x20
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x19, x15, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x20, 5(x11)
li x14, 0 # SDModel boundary_value: integer boundary operand
sext.h x14, x14
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x18, x17, -758
li x17, 1 # SDModel boundary_value: integer boundary operand
mulhu x14, x17, x15
csrrwi x18, cycle, 1
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x14, 11(x9)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x15, x17, 60
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w x18, x19, (x12)
fleq.s x14, f14, f19
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x15, x14
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x19, x19, x18
fminm.s f19, f19, f16
csrrs x18, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919034
li x18, 1 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x18, x13, (x10)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f13, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x20, x18, 51
li x20, -1 # SDModel boundary_value: integer boundary operand
bclri x20, x20, 7
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x13, x16, 16
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x13, x15, (x8)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x16, x19, x19
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x18, x16, (x10)
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x14, 15(x12)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x16
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f14, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x19, x16
csrrwi x13, mtval, 18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f16, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x19, x20, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f17, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.d f15, f13, f15
csrrs x15, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x19, x13, x16
lui x17, 278528
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f20, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.lui x14, 0xffff9
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x19, x13, x17
li x13, 1 # SDModel boundary_value: integer boundary operand
slli.uw x13, x13, 25
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x14, 8(sp)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x15, x19, x14
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x20, x16, (x11)
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 1(x8)
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f15, 14(x11)
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f20, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x18, rtz
csrrs x15, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x11)
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x15, dyn
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 0(x10)
li x11, 2415919051
li x16, 0 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x16, x17, (x11)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x13, x15, (x12)
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 13(x10)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x14, x16, (x8)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x17, x13, (x9)
lui x17, 36864
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x18, x20, (x8)
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 13(x8)
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x20, 8(x9)
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x14, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f19, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fdiv.s f15, f17, f17, rtz
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f17, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f20, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919058
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x15, x17, (x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f17, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fminm.d f19, f20, f13
csrrs x16, fflags, x0
c.lui x14, 0xfffe1
fminm.d f16, f19, f17
csrrs x18, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x18, 43
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x13, 12(x9)
fence.tso
fnmsub.s f20, f15, f16, f16, rdn
csrrs x18, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x14, x20, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f19, f15, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmsub.d f18, f15, f18, f18, rtz
csrrs x13, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x14, x17, x17
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x19, x14, x13
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x16, x18, 25
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x17, x19, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f17, f20, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x16, x17, 1613
li x16, -2708767249745970882
li x16, 0 # SDModel boundary_value: integer boundary operand
csrrs x16, instret, x16
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x15, x18, 10
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f15, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x16, rtz
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f14, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f13, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
lui x16, 290816
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
mulw x13, x13, x14
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x14, x20
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x13, 13(x12)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x13, x19
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x15, x17, (x8)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x13, x15, 35
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x20, x14
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x17, x16, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f19, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fleq.d x20, f18, f18
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x13, rne
csrrs x19, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
max x14, x19, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
binvi x18, x20, 9
li x19, 0 # SDModel boundary_value: integer boundary operand
cpop x15, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f15, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fli.d f20, 256.0
csrrs x18, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
bext x19, x18, x17
fleq.d x16, f20, f15
csrrs x15, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x20, x15
lui x15, 548864
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
andi x18, x13, -1714
fence.i
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x13, x18
fmaxm.d f17, f15, f20
csrrs x19, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x18
csrrs x19, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x19, x17, (x12)
li x19, 1 # SDModel boundary_value: integer boundary operand
slt x19, x19, x15
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x13, 47
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x16, dyn
csrrs x17, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x20, x15
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x15, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f16, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
minu x15, x19, x15
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
minu x19, x15, x15
li x10, 2415919060
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x17, x15, (x10)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x16, x17
li x16, 0 # SDModel boundary_value: integer boundary operand
ori x18, x16, -896
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2198631741 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f13, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f13, f17, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f15, f19, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x15, 10
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f20, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x19, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
clzw x15, x15
fence.i
li x20, -1 # SDModel boundary_value: integer boundary operand
c.add x13, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f15, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x14, x13, 1169
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x18, x13, 1779
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f16, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x13, 0(sp)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x14, x14, x16
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x19, x19, (x8)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x20, x13
li x9, 2415919047
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x20, x14, (x9)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x14, x16
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f18, 16(x8)
csrrs x16, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x13, x14, 2
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srai x14, 3
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x20, x14, 1550
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f13, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f17, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x14, 4(x10)
fleq.d x18, f18, f15
csrrs x15, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
ori x16, x14, -1817
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f17, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x14
csrrs x19, fflags, x0
fence.i
fli.d f20, 256.0
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f13, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x17, x14, (x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f20, f17, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x18, x18, 9
li x14, 1 # SDModel boundary_value: integer boundary operand
ctzw x13, x14
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f19, f15, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x17, x15, -863
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x19, dyn
csrrs x18, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x14, x18, -344
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnjn.d f18, f13, f13
csrrs x14, fflags, x0
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 3(x9)
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x20, x13
fminm.s f18, f16, f15
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f13, f18, f14, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f17, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f19, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x14, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f17, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.aq x15, x16, (x12)
li x17, 1 # SDModel boundary_value: integer boundary operand
bexti x17, x17, 21
fminm.d f18, f17, f17
csrrs x14, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
srlw x17, x13, x20
fence r, o
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srli x13, 10
fmaxm.s f17, f18, f13
csrrs x18, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x19, x17, (x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f17, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f15, 7(x12)
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f19, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.li x15, -1
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f20, f18, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x19, x15, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 8(x10)
li x19, 0 # SDModel boundary_value: integer boundary operand
sllw x15, x19, x15
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x14
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x16, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
minu x17, x14, x17
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x17, 16(x11)
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 1(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x8)
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x14, x15, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f13, f15, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x16, x14, x15
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
addi x13, x20, -639
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x17, x19, x14
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x18, x13, x16
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x14
csrrs x13, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x19
csrrs x18, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x16, x20, x14
li x14, 0 # SDModel boundary_value: integer boundary operand
cpop x17, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x13, x15
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x15, 16(sp)
li x13, -1 # SDModel boundary_value: integer boundary operand
c.srai x13, 22
li x17, 0 # SDModel boundary_value: integer boundary operand
c.slli x17, 62
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x19, 14(x8)
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x13, 12(x9)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x19, x14, (x8)
li x19, -1 # SDModel boundary_value: integer boundary operand
bclri x15, x19, 28
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x15, 24
li x16, -1 # SDModel boundary_value: integer boundary operand
c.addiw x16, -25
li x16, -1 # SDModel boundary_value: integer boundary operand
subw x18, x16, x20
c.lui x18, 0xffffb
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binv x19, x14, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x15, x13, -309
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 8(x11)
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x13, rtz
csrrs x13, fflags, x0
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x14, 6(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f13, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x13, rmm
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f14, f18, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x15, dyn
csrrs x14, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
slti x17, x20, 630
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x17, x18, 1990
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x18, 8(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f13, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x13, x16, x16
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x15, x15, x13
fminm.d f14, f16, f20
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f16, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x18, x20, x13
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.aq x19, x13, (x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4264713421 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 859185012 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f18, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x19, frm, x20
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add.uw x13, x16, x20
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x20, x15, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f16, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x17, x17, 45
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f16, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f16, f18, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
andi x16, x17, -1312
fltq.s x14, f19, f14
csrrs x15, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x16, 31
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x20, 9(x11)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x17, x20, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 0(x8)
csrrs x16, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
mulhsu x14, x18, x16
li x15, -1 # SDModel boundary_value: integer boundary operand
max x17, x15, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x19, x19, (x9)
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x17, x20
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x15, x16, (x9)
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x20, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f19, f17, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x13, x15, 32
li x19, 0 # SDModel boundary_value: integer boundary operand
bclri x15, x19, 5
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x18, x13, 22
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 11(x8)
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x19, x20
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x14, x17, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f13, f14, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x18, rtz
csrrs x16, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f14, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x19, x20, 13
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x14, 7(x12)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x14, x13, 28
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x17, x20, 34
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f15, f17, f16, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.and x13, x13
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x18, x19, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
mulhsu x15, x15, x16
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 3(x11)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x13, x13, x20
c.ebreak
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f19, f15, f20, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x20, x18
fli.s f17, 0.5
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
c.addiw x17, -1
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add.uw x17, x18, x17
li x14, -1 # SDModel boundary_value: integer boundary operand
slli x17, x14, 55
li x16, 0 # SDModel boundary_value: integer boundary operand
slti x15, x16, -1355
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f15, f19, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 3(x10)
lui x16, 1036288
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 4(x10)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x15, x15
li x13, 7214185128664743313
li x13, 1 # SDModel boundary_value: integer boundary operand
csrrs x17, dscratch1, x13
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 8(sp)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x16, x17
li x16, 1 # SDModel boundary_value: integer boundary operand
c.addiw x16, -21
li x16, 0 # SDModel boundary_value: integer boundary operand
bexti x15, x16, 32
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srli x17, x16, 61
li x17, 1 # SDModel boundary_value: integer boundary operand
ori x20, x17, -1311
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x19, 7(x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 5111200807323673842 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -3122849386957989467 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f14, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x15, x15, 54
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x14, x20, (x11)
li x13, -1 # SDModel boundary_value: integer boundary operand
or x20, x13, x16
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x20, x17, (x11)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x16, x20, 25
li x18, -1 # SDModel boundary_value: integer boundary operand
mulhsu x14, x18, x16
c.ebreak
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x20, x20, 23
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f20, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
c.addiw x18, -30
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x13, x19, (x12)
fence.i
fltq.s x18, f16, f15
csrrs x15, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x17, x16
li x16, 1 # SDModel boundary_value: integer boundary operand
slt x15, x16, x13
li x14, 1 # SDModel boundary_value: integer boundary operand
sub x20, x14, x13
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 5(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f16, f14, f20, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919070
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x17, x15, (x12)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x18, x15, -175
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f16, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 9
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
csrrw x14, fflags, x15
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f14, f16, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x15, x13, x16
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 16(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f17, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fdiv.s f15, f15, f15, rne
csrrs x14, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x19, x19, -216
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f13, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.s x17, f18, f14
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x19, dyn
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f15, f20, f19, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f20, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x14, x18, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srai x13, 14
li x19, -1 # SDModel boundary_value: integer boundary operand
sub x14, x19, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.ebreak
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x19, x17
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d x16, x15, (x8)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
ctz x13, x17
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 0(sp)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.aq x18, x15, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addiw x13, 1
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x13, x19
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x20, x16, x19
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x18
csrrs x16, fflags, x0
li x10, 2415919053
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x19, x18, (x10)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x19, x20, (x9)
fence.i
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f20, f14, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x20, x15, (x8)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x16, x20, x13
fmsub.d f13, f18, f18, f14, dyn
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f19, f17, f20, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x19, x14, -367
li x19, 0 # SDModel boundary_value: integer boundary operand
sraiw x19, x19, 31
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f18, f15, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x13, x20, (x9)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f18, f16, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x19, x16, x15
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
min x16, x14, x13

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