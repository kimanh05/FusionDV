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
li x13, 0x9e0c0f21a31be773
li x14, 0x23179d346b786628
li x15, 0x8261974ad8a6c8a6
li x16, 0x197e8eedf0afe493
li x17, 0xe949f2a8cb6c1f37
li x18, 0x8da6ecd91fa4b2ca
li x19, 0xe0fda8d176b7aae0
li x20, 0xd08aebd00aa29650
li x8, 0xb547a2b9d66292ff
fmv.d.x f13, x8
li x8, 0x95e4bd5f469ede25
fmv.d.x f14, x8
li x8, 0x7312e560611523bb
fmv.d.x f15, x8
li x8, 0x274492d5e372b8a8
fmv.d.x f16, x8
li x8, 0x2891225620d04933
fmv.d.x f17, x8
li x8, 0x5c04155f9b36c711
fmv.d.x f18, x8
li x8, 0x7a1b2b7481f5a2c0
fmv.d.x f19, x8
li x8, 0x153bdbf191901474
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xef01e7fb996b962a
sd x10, 0(x9)
li x10, 0xf467ec4ee6785a60
sd x10, 8(x9)
li x10, 0x1be83f8ad29f2dfc
sd x10, 16(x9)
li x10, 0x2022caa9ce2df37e
sd x10, 24(x9)
li x10, 0xb39b1106e774e7ef
sd x10, 32(x9)
li x10, 0x3677e4cac4ed168a
sd x10, 40(x9)
li x10, 0xd25ac5c31a395b3
sd x10, 48(x9)
li x10, 0x7bd01133c5b27aef
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x18, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f17, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 30
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x13, mcause, x17
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpopw x19, x20
c.xor x15, x14
fsgnjn.d f17, f17, f14
csrrs x19, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x19, x16
slli x13, x16, 10
fence.i
c.lui x16, 0xfffe7
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x13, x15, x19
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x14, 1 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x20, x19, 1626
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x20, dyn
csrrs x19, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclri x17, x18, 53
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
sra x19, x15, x14
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 3(x11)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binvi x18, x18, 37
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.l.s x17, f18, dyn
csrrs x16, fflags, x0
sh1add.uw x13, x15, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
or x14, x19, x20
fmax.d f15, f16, f16
csrrs x16, fflags, x0
fmaxm.s f13, f14, f19
csrrs x14, fflags, x0
c.li x16, -13
fmadd.s f16, f14, f14, f15, rtz
csrrs x16, fflags, x0
fle.s x19, f13, f18
csrrs x15, fflags, x0
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 4(x11)
divu x20, x13, x16
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x17, x16, x19
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x20
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 16(x12)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x18, x17
li x10, 2415919072
amoadd.d x16, x19, (x10)
fminm.d f19, f19, f16
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x13, x15, x16
fmadd.d f17, f14, f14, f14, dyn
csrrs x15, fflags, x0
li x8, 2415919066
lh x19, 5(x8)
bclri x16, x19, 25
fence.i
li x12, 2415919064
c.lw x15, 0(x12)
li x14, -1 # SDModel boundary_value: integer boundary operand
max x13, x14, x20
fltq.d x18, f17, f16
csrrs x17, fflags, x0
fcvt.s.w f16, x13, dyn
csrrs x13, fflags, x0
mulh x16, x15, x19
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 0(x10)
li x2, 2415919035
c.swsp x18, 4(sp)
mulh x13, x19, x14
bseti x20, x15, 4
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x14, x15, (x8)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 8(sp)
li x8, 2415919064
amoand.d.aqrl x13, x15, (x8)
sext.b x14, x13
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 12(x8)
li x20, 4404438269825550630
csrrs x20, instret, x20
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 8(x9)
fcvt.d.wu f16, x17
csrrs x19, fflags, x0
fence ior, orw
li x18, 0 # SDModel boundary_value: integer boundary operand
c.addiw x18, 21
fsqrt.s f17, f19, dyn
csrrs x15, fflags, x0
fclass.d x13, f17
csrrs x13, fflags, x0
c.ebreak
c.li x19, -32
li x15, 1 # SDModel boundary_value: integer boundary operand
clz x15, x15
fsgnjn.d f19, f14, f14
csrrs x19, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x16, x13
fence.i
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x20, x14, x15
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x19, x18, (x8)
li x13, 2
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
csrrw x20, frm, x13
divw x16, x16, x13
c.xor x15, x13
slli.uw x16, x16, 62
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 5(x10)
csrrs x18, fflags, x0
li x16, -7739272095393564176
li x16, 0 # SDModel boundary_value: integer boundary operand
csrrc x17, dscratch1, x16
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x20, rne
csrrs x16, fflags, x0
fmadd.d f13, f19, f16, f18, rdn
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f15, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.li x14, 21
fcvtmod.w.d x14, f20, rtz
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919063
amoor.d.aqrl x17, x15, (x8)
li x2, 2415919052
c.sdsp x19, 0(sp)
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 16(x10)
fsgnj.d f18, f16, f17
csrrs x19, fflags, x0
sltiu x16, x18, -1448
add.uw x17, x17, x16
min x17, x13, x19
subw x18, x19, x17
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 15(x11)
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f15, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x13, 10(x12)
fmadd.d f14, f15, f20, f14, rup
csrrs x14, fflags, x0
orc.b x14, x14
sra x18, x19, x19
fmul.d f20, f14, f14, rdn
csrrs x18, fflags, x0
fsgnjx.d f14, f19, f19
csrrs x16, fflags, x0
fence.i
fmax.s f14, f18, f15
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
binvi x17, x13, 31
c.slli x17, 41
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f14, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919055
amoand.w x17, x14, (x8)
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 7(x12)
li x11, 2415919042
amoor.d.aqrl x15, x20, (x11)
clz x13, x17
fclass.s x18, f15
csrrs x16, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srai x15, 55
fsgnjn.s f19, f13, f18
csrrs x13, fflags, x0
li x10, 2415919069
fsd f19, 3(x10)
csrrs x16, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x17, x20, (x9)
bseti x20, x18, 21
li x12, 2415919066
lh x13, 4(x12)
or x20, x18, x19
fleq.s x13, f18, f16
csrrs x19, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x13, 16(sp)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x13, x17
sraw x17, x20, x19
fmv.d.x f14, x13
csrrs x13, fflags, x0
fcvt.wu.s x20, f13, rmm
csrrs x16, fflags, x0
flt.d x18, f16, f20
csrrs x16, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x15, x15
fdiv.s f17, f19, f17, dyn
csrrs x20, fflags, x0
sra x17, x16, x19
fleq.s x17, f19, f19
csrrs x14, fflags, x0
bclr x15, x17, x20
addw x18, x20, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f16, f19, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
or x18, x19, x16
fence ior, iow
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x17, x14, (x9)
mulhu x14, x19, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvtmod.w.d x15, f18, rtz
csrrs x17, fflags, x0
li x10, 2415919035
amoadd.d.aqrl x19, x13, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f19, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsqrt.d f20, f18, rmm
csrrs x18, fflags, x0
minu x17, x20, x20
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x13, x13, 1167
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x16, x17, (x9)
srlw x20, x19, x15
sh1add.uw x17, x16, x15
c.slli x17, 22
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x13, 27
fcvt.s.d f15, f17, rne
csrrs x13, fflags, x0
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 10(x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f14, f20, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
addw x15, x15, x18
addi x18, x20, -345
fcvt.s.l f13, x18, rmm
csrrs x17, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f18, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
addw x17, x14, x14
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
max x17, x14, x18
fmsub.s f16, f14, f20, f14, rtz
csrrs x17, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
max x17, x18, x16
fnmadd.s f18, f20, f19, f19, rup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f19, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x14, x15, (x9)
feq.s x14, f20, f15
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f18, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnjn.d f18, f20, f20
csrrs x15, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 0(x8)
addi x13, x19, 1411
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x17, x15
li x9, 2415919065
amoand.w x17, x17, (x9)
fltq.d x16, f13, f14
csrrs x17, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x17, x15
li x13, -1 # SDModel boundary_value: integer boundary operand
bclri x17, x13, 51
fence.i
fsub.s f19, f19, f20, rtz
csrrs x15, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x15, 0(sp)
binvi x16, x20, 58
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x19, x14, x15
li x9, 2415919033
fsd f13, 11(x9)
csrrs x13, fflags, x0
xori x19, x17, -1013
li x18, 0 # SDModel boundary_value: integer boundary operand
clz x19, x18
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x19, x13, x13
c.srli x14, 50
fence.i
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x20, -18
c.ebreak
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x18, x20, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f14, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fltq.s x17, f20, f14
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 0(x10)
c.addiw x18, -3
fcvt.w.s x14, f17, rdn
csrrs x20, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x19, x20
fsgnjx.d f13, f18, f20
csrrs x13, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x16, x20, x20
li x11, 2415919043
amomin.w.aq x13, x14, (x11)
min x18, x16, x17
rem x15, x19, x15
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x14, 11
li x8, 2415919060
lwu x16, 11(x8)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.rl x16, x13, (x10)
cpopw x19, x18
li x10, 2415919069
c.sd x15, 8(x10)
feq.s x16, f15, f16
csrrs x18, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x16, x15, (x10)
li x9, 2415919037
amomin.w.aqrl x20, x20, (x9)
fence.i
fclass.s x18, f13
csrrs x13, fflags, x0
li x17, 6439704651320208278
csrrs x18, instret, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f18, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
sext.h x20, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f17, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
sh3add x16, x20, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f13, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmadd.d f17, f13, f19, f19, rne
csrrs x18, fflags, x0
froundnx.s f18, f18, dyn
csrrs x15, fflags, x0
fmv.x.w x20, f18
csrrs x16, fflags, x0
c.addi x15, 6
fminm.d f13, f16, f13
csrrs x13, fflags, x0
fcvt.w.d x13, f18, rne
csrrs x15, fflags, x0
fence.i
fmaxm.s f15, f20, f19
csrrs x16, fflags, x0
flt.s x15, f16, f15
csrrs x20, fflags, x0
srl x16, x19, x14
li x15, -1 # SDModel boundary_value: integer boundary operand
slliw x14, x15, 28
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x15
csrrs x17, fflags, x0
c.addw x15, x14
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x15, x20, x14
froundnx.d f15, f14, dyn
csrrs x13, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x13, x19
c.li x13, -29
fleq.d x15, f16, f13
csrrs x15, fflags, x0
slli.uw x13, x14, 46
sh2add.uw x15, x19, x19
fence.i
slt x19, x15, x13
li x16, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x16
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f16, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f17, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
srli x16, x14, 31
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x16, x15, (x12)
li x11, 2415919052
amoxor.d.aq x16, x16, (x11)
li x17, 0 # SDModel boundary_value: integer boundary operand
slli x19, x17, 2
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f13, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x20, 0 # SDModel boundary_value: integer boundary operand
slt x18, x20, x17
sh3add x14, x14, x16
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x8)
li x8, 2415919051
amomax.w.rl x17, x14, (x8)
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x19, 3(x10)
andi x14, x18, 1079
li x8, 2415919051
ld x19, 8(x8)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x18, x20, x17
fsgnjx.d f14, f13, f15
csrrs x13, fflags, x0
li x12, 2415919040
amomin.d.rl x15, x16, (x12)
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x18, 3(x12)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x15, x17, (x10)
fmsub.s f19, f20, f20, f13, dyn
csrrs x14, fflags, x0
fmax.s f13, f14, f20
csrrs x13, fflags, x0
li x9, 2415919052
sd x19, 14(x9)
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 14(x9)
xor x17, x14, x13
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x16, x13, (x9)
fsqrt.d f16, f13, dyn
csrrs x20, fflags, x0
fcvt.lu.d x15, f13, dyn
csrrs x14, fflags, x0
fence.i
li x2, 2415919062
c.sdsp x15, 16(sp)
bclr x17, x20, x14
c.lui x20, 0x8
fsub.d f14, f13, f18, rdn
csrrs x18, fflags, x0
mulh x17, x13, x20
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x17, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f15, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x19, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x19, x17
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x16, x16
fsqrt.s f19, f17, dyn
csrrs x14, fflags, x0
li x9, 2415919034
amomax.d x18, x20, (x9)
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 16(x8)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x14, x19, 410
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
froundnx.d f17, f16, rtz
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f20, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
srliw x18, x18, 13
c.mv x17, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f13, f18, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 1
csrrs x20, frm, x18
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x14
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x16
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f16, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f19, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
srl x14, x17, x13
c.addw x15, x14
fleq.d x17, f16, f20
csrrs x18, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
li x8, 2415919034
amomaxu.d x13, x20, (x8)
sra x14, x20, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f13, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.s f17, f18, f15
csrrs x14, fflags, x0
c.addw x14, x14
fmul.d f18, f13, f15, rmm
csrrs x17, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x17, x13, (x12)
fcvt.s.l f13, x18, dyn
csrrs x16, fflags, x0
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x18, 7(x12)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x18, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f13, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
feq.d x19, f15, f13
csrrs x19, fflags, x0
fmul.s f15, f17, f20, rmm
csrrs x18, fflags, x0
fli.d f17, 1.0
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f16, f13, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
sra x19, x19, x17
fleq.d x19, f16, f15
csrrs x20, fflags, x0
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x14, x18
c.nop
fence.i
li x2, 2415919033
c.lwsp x18, 4(sp)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x19, x20, (x8)
fli.s f18, 0.625
csrrs x20, fflags, x0
minu x16, x15, x17
li x19, -1 # SDModel boundary_value: integer boundary operand
addw x18, x19, x15
remw x18, x15, x17
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 4(x10)
fltq.s x13, f19, f15
csrrs x19, fflags, x0
li x10, 2415919034
amoxor.w.aq x16, x20, (x10)
mulhu x18, x20, x18
fminm.d f19, f19, f19
csrrs x15, fflags, x0
li x12, 2415919045
c.sw x13, 16(x12)
fsgnjn.s f14, f14, f17
csrrs x16, fflags, x0
slli.uw x14, x20, 59
srliw x15, x19, 0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f20, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.s x16, f19, f16
csrrs x14, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x20, x17, -674
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
clzw x14, x20
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x14, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f16, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
min x16, x18, x16
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f19, f18, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
ori x17, x14, 1791
mulw x17, x18, x13
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 16(x10)
li x9, 2415919041
sw x16, 14(x9)
li x18, -1 # SDModel boundary_value: integer boundary operand
cpop x20, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
clz x14, x19
fence.i
remw x17, x16, x18
sh1add.uw x13, x19, x16
li x10, 2415919055
amomaxu.d x16, x13, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
mulhsu x18, x20, x14
addiw x20, x18, -1450
bext x20, x19, x16
fmul.s f19, f20, f18, dyn
csrrs x15, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d x18, x20, (x10)
slli.uw x20, x19, 8
fmax.d f16, f14, f16
csrrs x18, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
slti x15, x15, -22
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x16, x15, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 6(x12)
c.sub x15, x15
fleq.d x18, f20, f18
csrrs x16, fflags, x0
li x8, 2415919064
lh x17, 6(x8)
li x12, 2415919040
li x17, -1 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x17, x18, (x12)
li x8, 2415919044
fsd f20, 12(x8)
csrrs x16, fflags, x0
li x9, 2415919072
amoand.d.aq x15, x17, (x9)
sh2add.uw x15, x19, x19
c.sub x15, x15
c.andi x14, 27
li x9, 2415919070
sd x14, 16(x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8831987278512146664 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4468786481421941801 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f18, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.s.d f15, f17, rtz
csrrs x13, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x17, x13
fmin.s f13, f20, f13
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
bclr x13, x15, x17
c.addw x15, x14
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x16, x14, x18
fcvt.s.d f16, f13, rdn
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.w f17, x17, dyn
csrrs x15, fflags, x0
fli.d f13, 0x1.0p-15
csrrs x14, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x15, 8(sp)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x16, -6
li x17, 1 # SDModel boundary_value: integer boundary operand
bseti x18, x17, 8
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 3415485764704290324 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 8884546304610464450 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f14, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.d x15, f19, f17
csrrs x20, fflags, x0
fleq.s x15, f18, f13
csrrs x16, fflags, x0
fmv.x.w x15, f19
csrrs x14, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x14
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x13, 44
fcvt.s.d f18, f14, dyn
csrrs x13, fflags, x0
fnmsub.s f17, f20, f16, f17, rup
csrrs x18, fflags, x0
fminm.s f16, f18, f15
csrrs x20, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 0(x8)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x15, x17, x14
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x20, x18, x16
li x11, 2415919034
amoor.w.aqrl x14, x19, (x11)
slliw x17, x19, 10
fmin.d f13, f15, f15
csrrs x18, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 0(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f20, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919034
amominu.d.aq x14, x14, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f13, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.w.s x20, f19, rtz
csrrs x17, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x14, 33
li x19, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x19, x13
bexti x20, x16, 60
c.subw x13, x13
fsub.s f20, f15, f15, rmm
csrrs x19, fflags, x0
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x20, x14, x16
ori x15, x13, 1536
flt.d x16, f18, f19
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f17, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmsub.d f15, f13, f18, f16, rtz
csrrs x18, fflags, x0
slt x14, x20, x19
fli.d f17, 0.375
csrrs x20, fflags, x0
slt x18, x20, x18
li x10, 2415919072
lw x15, 4(x10)
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 2(x12)
max x20, x14, x16
fminm.d f18, f16, f14
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
rem x15, x20, x16
fcvt.s.d f18, f19, rdn
csrrs x18, fflags, x0
andi x14, x16, 1514
fclass.s x15, f15
csrrs x19, fflags, x0
fcvt.d.s f19, f19
csrrs x14, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
add x19, x20, x16
c.li x16, -2
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x17, x17
c.srai x15, 16
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x15, x17, 1818
feq.d x17, f20, f20
csrrs x16, fflags, x0
bclri x15, x19, 22
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x14, x17, x15
andi x16, x16, -1132
fle.s x19, f19, f14
csrrs x13, fflags, x0
fmadd.s f13, f20, f14, f13, dyn
csrrs x20, fflags, x0
fmax.d f19, f15, f15
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f14, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919047
amomax.d.aqrl x17, x16, (x8)
bseti x13, x15, 16
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 2(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f14, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
flt.d x14, f15, f18
csrrs x15, fflags, x0
mulhu x17, x19, x17
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x18, rup
csrrs x15, fflags, x0
fcvt.s.l f14, x15, rup
csrrs x14, fflags, x0
xori x15, x18, 1354
li x14, 1 # SDModel boundary_value: integer boundary operand
andi x15, x14, 1513
li x11, 2415919037
lhu x20, 1(x11)
divu x16, x16, x14
fli.s f19, 0x1.0p-7
csrrs x14, fflags, x0
li x10, 2415919037
sw x14, 15(x10)
divuw x18, x17, x14
li x12, 2415919068
amoor.w.aqrl x16, x17, (x12)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x19, x20, -324
fadd.d f16, f19, f20, rdn
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x17, x20, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f19, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x16, x15, (x10)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srai x15, x16, 39
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x15, x13, (x12)
fli.s f14, 0x1.0p-8
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f15, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919040
lw x16, 16(x8)
li x8, 2415919032
amomax.w.aqrl x15, x15, (x8)
slt x17, x13, x13
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x14, x17, x15
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x20, x20
li x9, 2415919048
amominu.w.rl x13, x15, (x9)
srli x16, x13, 19
add x16, x16, x15
li x13, -1 # SDModel boundary_value: integer boundary operand
bclr x13, x13, x14
fcvt.lu.s x20, f20, dyn
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x16, x13, 0
c.mv x19, x17
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 9(x10)
add.uw x15, x17, x13
li x18, 1 # SDModel boundary_value: integer boundary operand
slli.uw x18, x18, 55
fmsub.s f15, f17, f19, f14, rup
csrrs x14, fflags, x0
feq.s x20, f15, f15
csrrs x15, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.rl x13, x18, (x12)
fcvt.lu.d x19, f19, dyn
csrrs x14, fflags, x0
fround.d f17, f16, dyn
csrrs x14, fflags, x0
fmaxm.s f16, f19, f20
csrrs x14, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
c.slli x19, 54
fmax.d f18, f16, f13
csrrs x16, fflags, x0
rem x13, x13, x15
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x13, x15, (x12)
fleq.s x18, f19, f18
csrrs x18, fflags, x0
fnmsub.d f19, f15, f14, f13, rdn
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f15, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x15, x13, x13
li x12, 2415919065
sw x14, 11(x12)
li x18, -1 # SDModel boundary_value: integer boundary operand
sub x13, x18, x15
divw x15, x18, x14
li x12, 2415919071
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x13, x14, (x12)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 0(sp)
rem x20, x15, x17
sraiw x13, x20, 10
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x13, x15, x17
sh2add x19, x13, x19
li x18, -1 # SDModel boundary_value: integer boundary operand
mulhsu x15, x18, x14
add.uw x15, x16, x19
bseti x18, x13, 35
mulhu x20, x17, x17
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 8(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f16, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmaxm.s f16, f17, f17
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f14, f18, f16, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f19, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.s f19, 0.25
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f20, f17, f20, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.add x16, x14
lui x19, 425984
li x8, 2415919064
lwu x19, 0(x8)
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 15(x9)
c.or x13, x13
div x16, x18, x13
fsqrt.d f18, f14, dyn
csrrs x18, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
c.ebreak
fsqrt.d f14, f17, rne
csrrs x15, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x16, x19, 1671
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x13, x14, 0
li x16, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x16, x13
fnmsub.s f14, f14, f18, f18, dyn
csrrs x14, fflags, x0
fmv.d.x f19, x18
csrrs x16, fflags, x0
fnmsub.d f17, f14, f18, f16, rdn
csrrs x19, fflags, x0
min x20, x16, x18
srliw x13, x14, 17
maxu x15, x15, x15
srlw x16, x15, x16
fli.d f17, 1.5
csrrs x16, fflags, x0
li x8, 2415919035
lhu x14, 8(x8)
remuw x13, x15, x18
divw x16, x18, x18
c.subw x13, x13
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x15, x18, (x11)
sh2add x17, x19, x13
binvi x20, x16, 63
sext.h x19, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3641008860 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2813466514 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f15, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
flt.d x14, f16, f16
csrrs x15, fflags, x0
fence.i
flt.s x19, f14, f13
csrrs x15, fflags, x0
li x9, 2415919065
amoand.d.aq x18, x19, (x9)
li x10, 2415919050
fsd f20, 3(x10)
csrrs x17, fflags, x0
clz x16, x19
divuw x13, x20, x18
fmax.d f15, f17, f20
csrrs x13, fflags, x0
fcvt.l.d x13, f14, rmm
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f14, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrwi x19, frm, 23
srlw x17, x16, x19
c.nop
li x15, 1 # SDModel boundary_value: integer boundary operand
bseti x20, x15, 31
fence.i
fence.tso
li x16, 0 # SDModel boundary_value: integer boundary operand
bexti x16, x16, 48
c.andi x14, -11
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x18, 0 # SDModel boundary_value: integer boundary operand
bext x17, x18, x16
ori x17, x19, -1839
li x10, 2415919064
amoswap.w.aq x15, x13, (x10)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
min x19, x19, x13
fleq.s x15, f17, f17
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x15, x19
fmul.d f19, f15, f18, rtz
csrrs x16, fflags, x0
srliw x18, x14, 13
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x18, x19, 1334
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1889910034 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2691045321 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f14, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fli.d f15, 1.25
csrrs x16, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x17, x17, (x9)
feq.s x18, f17, f14
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x19, x20
srai x13, x13, 9
fminm.s f15, f13, f15
csrrs x18, fflags, x0
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 11(x8)
li x9, 2415919058
fsw f14, 4(x9)
csrrs x17, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
min x13, x14, x18
fmul.s f18, f15, f15, rup
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f18, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fnmadd.s f15, f16, f16, f17, rdn
csrrs x17, fflags, x0
fmin.s f17, f16, f14
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
zext.h x19, x15
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x19, x17
fence.i
li x11, 2415919072
amoor.d.aq x20, x16, (x11)
fsqrt.s f15, f17, rne
csrrs x14, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x18, x19, x17
li x12, 2415919057
amomax.w x16, x18, (x12)
li x11, 2415919065
amominu.d.aqrl x19, x17, (x11)
li x12, 2415919054
ld x20, 10(x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f18, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.w.d x15, f18, dyn
csrrs x13, fflags, x0
mulw x16, x15, x19
c.addi16sp sp, 16
c.addi x15, -14
li x16, 1 # SDModel boundary_value: integer boundary operand
sra x15, x16, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f20, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x13, x17
sh2add.uw x19, x16, x18
li x13, 0 # SDModel boundary_value: integer boundary operand
c.addiw x13, 11
li x11, 2415919068
amomaxu.d.aqrl x16, x20, (x11)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x16, x15, x14
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x20, x15, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x16, x14
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x13, 15(x11)
fence.i
fence.i
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 5(x10)
fmv.w.x f15, x20
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f13, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x17, x19, (x10)
c.li x16, 25
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x13, rtz
csrrs x14, fflags, x0
fcvt.lu.d x17, f20, dyn
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f14, f20, f14, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sext.h x19, x18
fence.i
srai x19, x14, 56
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f13, f19, f15, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919047
ld x19, 13(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f20, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
sext.b x16, x20
li x11, 2415919037
amoswap.d.aqrl x13, x16, (x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f17, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f19, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f15, f20, f14, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0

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