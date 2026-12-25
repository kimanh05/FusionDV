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
li x13, 0x88f563de954fa3d5
li x14, 0x76463fd4895aecd5
li x15, 0x4b5c32c18f9e16cf
li x16, 0xbde17c976f7fcd49
li x17, 0x9d921edd6d183f51
li x18, 0xf599b882894d78fb
li x19, 0xb309b8cdc0198514
li x20, 0x16488769cd2c36e
li x8, 0xf2248bf09e196256
fmv.d.x f13, x8
li x8, 0xe1b70c331d453eff
fmv.d.x f14, x8
li x8, 0x322604c63341743b
fmv.d.x f15, x8
li x8, 0xeafb3c5a4456922d
fmv.d.x f16, x8
li x8, 0x7743be10278d9bbc
fmv.d.x f17, x8
li x8, 0x110d4352e768f96c
fmv.d.x f18, x8
li x8, 0xe500a065341d8c6f
fmv.d.x f19, x8
li x8, 0xc9a4f61c2fbe8695
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd195693cfcf3a911
sd x10, 0(x9)
li x10, 0x8f524a3a54c251e9
sd x10, 8(x9)
li x10, 0x6f1163b7861d9e6d
sd x10, 16(x9)
li x10, 0x17c65b262b66f1dd
sd x10, 24(x9)
li x10, 0xe53f5bd40b49e2a5
sd x10, 32(x9)
li x10, 0x8dd37f1a346d9aaa
sd x10, 40(x9)
li x10, 0xd17108e9165f6cc4
sd x10, 48(x9)
li x10, 0x321be3a7a19be40b
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x15, x18, x20
c.srli x14, 32
li x11, 2415919054
amoor.d x14, x15, (x11)
li x10, 2415919068
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x20, x14, (x10)
li x20, -1 # SDModel boundary_value: integer boundary operand
c.slli x20, 33
li x18, -1 # SDModel boundary_value: integer boundary operand
slli x18, x18, 22
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x15, 7(x9)
fsgnj.d f13, f20, f15
csrrs x18, fflags, x0
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f18, 16(x9)
csrrs x18, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x13, x16, x13
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x20, x17, (x8)
li x19, 1 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x19, x14
li x9, 2415919045
c.ld x15, 16(x9)
xor x20, x13, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f13, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x14, dyn
csrrs x19, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x14, x15, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1076335135633447994 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 5176064858890966937 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f13, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x19, x13, 1178
fcvt.s.l f16, x13, rdn
csrrs x13, fflags, x0
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 16(x12)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x14, x14
feq.d x13, f13, f20
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x15, 31
li x15, -1 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x17, x13
li x14, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x14, x15
li x8, 2415919068
amomin.w.rl x19, x17, (x8)
fli.d f14, 0.5
csrrs x20, fflags, x0
c.and x15, x14
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x19, x15, (x8)
fli.s f16, -1.0
csrrs x20, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x13, x19, x13
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x18, dyn
csrrs x18, fflags, x0
maxu x17, x14, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x17, x20
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x19, x17, x19
fmv.x.d x20, f17
csrrs x15, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
srli x15, x19, 34
li x11, 2415919047
amomaxu.w.aq x17, x20, (x11)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x16, x13
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.aq x17, x13, (x8)
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x13, 8(x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f15, f17, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x20, x14, x13
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x16
csrrs x20, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x15, x17, x15
fence.i
fltq.d x16, f16, f15
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x13, x15
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x16, rmm
csrrs x14, fflags, x0
fmsub.d f17, f14, f18, f14, rtz
csrrs x20, fflags, x0
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f17, 6(x11)
csrrs x17, fflags, x0
fmv.d.x f18, x14
csrrs x13, fflags, x0
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 14(x9)
fle.s x14, f13, f15
csrrs x14, fflags, x0
slti x16, x16, -1348
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.rl x15, x19, (x11)
fmax.s f17, f16, f14
csrrs x15, fflags, x0
mul x17, x15, x15
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x17, 27
fclass.d x16, f17
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f15, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x19, x15
orc.b x18, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add x14, x15, x17
divuw x13, x16, x19
fence irw, rw
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srli x17, x16, 58
sltu x17, x20, x18
sraiw x17, x15, 20
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x18, x14, x17
li x2, 2415919057
c.swsp x13, 8(sp)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x20, x15, 39
sltiu x18, x20, 106
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 3240307321 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2626127244 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f18, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmv.d.x f16, x13
csrrs x17, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x20, x19, (x10)
c.srai x15, 21
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 1(x11)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x14, x17, x18
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x17, dyn
csrrs x20, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
sub x15, x15, x17
fmadd.d f18, f20, f15, f18, dyn
csrrs x17, fflags, x0
fmaxm.d f14, f14, f19
csrrs x19, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x14, x16, 14
li x10, 2415919051
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x17, x13, (x10)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x20, rmm
csrrs x15, fflags, x0
li x12, 2415919048
c.ld x15, 16(x12)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x14, x20, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f13, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x13, x15
fmul.d f13, f14, f18, dyn
csrrs x13, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 8(x12)
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 1(x11)
fli.s f19, 4.0
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x14, 28
fmv.x.w x15, f15
csrrs x18, fflags, x0
fmv.x.w x19, f15
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f20, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
subw x18, x19, x18
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x20, x19
sll x16, x17, x18
li x19, 0 # SDModel boundary_value: integer boundary operand
cpopw x18, x19
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x17, dyn
csrrs x15, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x19, x19
li x19, 1 # SDModel boundary_value: integer boundary operand
c.slli x19, 58
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x14, x17, x19
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x14, 57
li x8, 2415919047
amomax.w x14, x19, (x8)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x20, x15
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x16
csrrs x14, fflags, x0
c.ebreak
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f14, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.wu.s x17, f17, dyn
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
subw x18, x16, x14
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x17, x14, (x8)
li x2, 2415919060
c.ldsp x14, 16(sp)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f20, f19, f17, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x20, x15, x14
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x17, x13, x18
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x18, 7(x11)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x13, x14, (x9)
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x14, 14(x10)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x16, x13, x19
fnmadd.d f19, f15, f17, f20, dyn
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f17, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
sh3add x19, x18, x13
fcvt.s.lu f17, x18, rmm
csrrs x14, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x20, rtz
csrrs x17, fflags, x0
subw x16, x13, x20
li x17, 1 # SDModel boundary_value: integer boundary operand
bclri x16, x17, 49
li x13, 0 # SDModel boundary_value: integer boundary operand
bseti x14, x13, 20
fmaxm.d f20, f19, f18
csrrs x17, fflags, x0
fmin.d f19, f20, f20
csrrs x18, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x15, x14, x16
li x18, 1 # SDModel boundary_value: integer boundary operand
xori x18, x18, -1507
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f13, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmsub.d f19, f18, f18, f14, rtz
csrrs x17, fflags, x0
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x17, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f13, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.lu.d x20, f17, dyn
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
xori x17, x14, -293
li x20, -7839233686151542389
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x20, time, x20
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 0(sp)
li x17, -1 # SDModel boundary_value: integer boundary operand
sltiu x20, x17, -1649
fsqrt.s f15, f19, rdn
csrrs x17, fflags, x0
fence.i
fcvt.wu.d x16, f17, rtz
csrrs x17, fflags, x0
fleq.d x19, f16, f14
csrrs x15, fflags, x0
fltq.s x16, f15, f20
csrrs x16, fflags, x0
fli.d f16, 256.0
csrrs x14, fflags, x0
fleq.d x14, f18, f18
csrrs x15, fflags, x0
fmaxm.s f20, f18, f15
csrrs x14, fflags, x0
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x15, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
slli.uw x16, x15, 28
sh3add x17, x18, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x13, rdn
csrrs x13, fflags, x0
flt.s x19, f17, f17
csrrs x16, fflags, x0
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 14(x10)
slt x20, x17, x20
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 5(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f20, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x19, x15, 9
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f13, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmadd.d f17, f13, f13, f20, rup
csrrs x13, fflags, x0
sltu x19, x17, x14
li x12, 2415919034
amomin.d.rl x17, x13, (x12)
bext x18, x17, x19
fleq.s x14, f13, f17
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
orc.b x14, x17
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
li x17, 1 # SDModel boundary_value: integer boundary operand
ori x20, x17, -1606
fmul.s f17, f19, f20, rup
csrrs x18, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
or x18, x20, x19
li x13, 1 # SDModel boundary_value: integer boundary operand
minu x14, x13, x14
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x16, x17, x20
fence.i
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x14, x16, (x9)
fround.d f17, f18, dyn
csrrs x15, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
xor x15, x19, x20
fli.s f19, 3.0
csrrs x18, fflags, x0
li x2, 2415919050
c.ldsp x17, 0(sp)
fle.d x19, f18, f20
csrrs x13, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x13, x20, 14
sra x15, x18, x20
fence.i
fli.s f17, 8.0
csrrs x20, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x19, x16, x20
fnmadd.d f20, f15, f13, f13, rne
csrrs x20, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x16, x18
csrrwi x19, fcsr, 5
ctz x16, x20
li x19, 1 # SDModel boundary_value: integer boundary operand
sraw x20, x19, x13
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x13, 6
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srli x13, 25
li x17, 0 # SDModel boundary_value: integer boundary operand
slliw x13, x17, 28
li x17, 1 # SDModel boundary_value: integer boundary operand
xor x18, x17, x19
bclr x13, x18, x14
li x18, 5201908724366212882
csrrw x15, instret, x18
c.subw x14, x14
cpopw x14, x17
c.subw x13, x13
slti x20, x19, 1980
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x19, x20, 2
li x8, 2415919042
amomaxu.d x15, x20, (x8)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x18, x15, 37
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x19, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f13, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence iorw, iow
fmin.d f17, f16, f14
csrrs x19, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x18, x20, x16
fsgnj.d f14, f15, f14
csrrs x18, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
and x17, x18, x14
rem x17, x15, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f15, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919036
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x13, x13, (x10)
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 4(x11)
csrrs x19, fflags, x0
c.add x14, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x13, x16
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x13
csrrs x13, fflags, x0
li x11, 2415919069
lbu x15, 10(x11)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x12)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x13, x17, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f16, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f15, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -9223372036854775783
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x16, mcause, x14
remuw x17, x20, x20
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.aq x20, x19, (x12)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srli x15, x20, 5
fence.i
rem x14, x15, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f15, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x20, x14
xor x15, x16, x15
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x8)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x15, x19, (x11)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x20, x20
li x19, -1 # SDModel boundary_value: integer boundary operand
c.addi x19, -7
fcvt.s.wu f18, x19, rmm
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f13, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919062
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x17, x20, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919067
c.sw x15, 4(x10)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f15, f17, f18, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f20, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
xori x20, x13, 206
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x14, x20, x20
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x17, 12(x12)
lui x13, 581632
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f19, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -7517479083888918246 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -7809792747364703036 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f15, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x14, 31
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 8(sp)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x15, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f18, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.s f14, f17, f14
csrrs x17, fflags, x0
li x12, 2415919036
amoswap.d.aqrl x20, x16, (x12)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x8, 2415919032
sw x14, 3(x8)
fli.d f15, 1.75
csrrs x14, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
li x14, 1 # SDModel boundary_value: integer boundary operand
srliw x14, x14, 25
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x13, x16, x16
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x15, x14, x14
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x13, x14, (x9)
li x15, -1 # SDModel boundary_value: integer boundary operand
slti x13, x15, 1045
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
sext.h x19, x16
li x13, 1 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
fcvt.s.lu f14, x16, rne
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f20, f15, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f18, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x15, x17, -1509
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f15, f18, f16, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f19, f13, f16, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
andi x14, x16, -27
sraiw x13, x17, 22
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f17, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnjn.s f19, f17, f13
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f17, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x17, 0 # SDModel boundary_value: integer boundary operand
bclr x20, x17, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f19, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919069
amomin.d.rl x14, x16, (x11)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x19, x13, 38
fsgnjx.d f15, f19, f14
csrrs x15, fflags, x0
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 13(x10)
li x12, 2415919060
amoxor.d.rl x14, x13, (x12)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x13, x15, x15
li x12, 2415919045
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x16, x19, (x12)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binv x14, x18, x16
srliw x18, x14, 13
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
fli.s f18, 0.625
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
andi x18, x19, -1288
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 8(x12)
fadd.s f19, f17, f13, rne
csrrs x19, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x18, x13, x14
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x13, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.s f15, f20, f19
csrrs x14, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x14, x18, (x9)
c.add x14, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f18, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.d f14, f16, f15
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
clz x15, x18
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x20, x20
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x20, x17, -345
c.subw x13, x14
li x18, -1 # SDModel boundary_value: integer boundary operand
mul x15, x18, x18
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addiw x14, 11
li x13, 0 # SDModel boundary_value: integer boundary operand
sltiu x14, x13, 554
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x17, x18, 0
fsgnjx.d f17, f14, f20
csrrs x18, fflags, x0
fence rw, w
srai x13, x16, 2
li x14, 0 # SDModel boundary_value: integer boundary operand
sll x16, x14, x14
add x13, x19, x14
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x19, x15, 537
fadd.s f20, f20, f16, rmm
csrrs x19, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
slti x18, x16, 145
sh2add.uw x17, x15, x19
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srl x15, x14, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f15, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x15, x19, (x9)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x18, x18, x17
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x19, x16, x20
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
slt x16, x15, x19
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x17, x15, 10
li x17, 0 # SDModel boundary_value: integer boundary operand
ctz x16, x17
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x14, 16(sp)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x18, x13, x13
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f16, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x16, x20
li x10, 2415919065
amoxor.w.aq x13, x13, (x10)
bclr x14, x15, x18
li x9, 2415919068
amoxor.w x15, x20, (x9)
fmaxm.s f19, f19, f18
csrrs x15, fflags, x0
fadd.d f20, f17, f14, rdn
csrrs x15, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 16(x10)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x18, 29
li x14, 0 # SDModel boundary_value: integer boundary operand
srliw x18, x14, 15
fmv.x.d x13, f14
csrrs x15, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x14, x18, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919051
c.sd x15, 0(x10)
li x15, -1 # SDModel boundary_value: integer boundary operand
sltiu x18, x15, 783
srai x13, x15, 30
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x13, x20, 1110
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 0(x9)
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x15, x15
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x16, x20, (x8)
li x15, -1 # SDModel boundary_value: integer boundary operand
sh3add x16, x15, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f20, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x17, x19, x20
fsgnjx.d f16, f16, f19
csrrs x17, fflags, x0
csrrsi x20, dscratch1, 1
li x18, -1 # SDModel boundary_value: integer boundary operand
subw x19, x18, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f20, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x15
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f18, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x19, x16
fcvt.s.lu f17, x19, rdn
csrrs x18, fflags, x0
li x12, 2415919033
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x13, x14, (x12)
li x17, 0 # SDModel boundary_value: integer boundary operand
cpopw x19, x17
minu x15, x20, x15
fltq.d x13, f17, f16
csrrs x18, fflags, x0
fleq.s x15, f17, f15
csrrs x20, fflags, x0
fltq.s x17, f13, f17
csrrs x17, fflags, x0
remu x16, x15, x17
bclri x19, x16, 57
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f14, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x15, x17, 56
li x20, 1 # SDModel boundary_value: integer boundary operand
bset x16, x20, x19
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x15, x17, 36
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f19, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x15, x17, (x9)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x15, x13, 393
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x19, dyn
csrrs x19, fflags, x0
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 15(x8)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
rem x20, x18, x20
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x16
csrrs x14, fflags, x0
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x17, x15
li x17, -1 # SDModel boundary_value: integer boundary operand
binvi x19, x17, 18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f14, f15, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x14, 21
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 12(x12)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x16, x20, 517
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919047
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x14, x18, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f19, f14, f20, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919056
amomin.d x15, x16, (x12)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
and x19, x18, x13
fleq.d x20, f17, f20
csrrs x17, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x15, x17, (x11)
fmsub.s f15, f13, f13, f13, rne
csrrs x17, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f17, f16, f14, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
orc.b x19, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhsu x19, x13, x16
c.addi16sp sp, 16
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x19
csrrs x19, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x15, x14
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x19, x16
bset x17, x20, x17
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x20, rdn
csrrs x18, fflags, x0
fsgnjx.d f16, f15, f14
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f20, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x13, x13, x19
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x16, x15, (x8)
fence.i
froundnx.s f16, f20, dyn
csrrs x16, fflags, x0
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 14(x12)
fence.i
sh1add x13, x19, x17
fmv.x.w x19, f14
csrrs x18, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f17, f15, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f17, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x20, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x10)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.aq x15, x17, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f17, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrwi x18, cycle, 20
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x18, x15, x16
fltq.s x16, f14, f15
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x14, x17
fleq.s x14, f17, f17
csrrs x15, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x18, x19
fsgnjn.s f15, f17, f19
csrrs x15, fflags, x0
li x9, 2415919032
amoswap.w x14, x18, (x9)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x17, rtz
csrrs x20, fflags, x0
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x19, 15(x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f17, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fleq.s x17, f18, f19
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f17, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fli.d f16, 0x1.0p-3
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f19, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fmaxm.s f18, f18, f16
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x14, 42
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x13, x18, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f19, f15, f18, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f15, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x15, -27
fmin.s f15, f16, f15
csrrs x17, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
xori x16, x20, 1132
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x16, x17
c.ebreak
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x18, x17
sext.b x19, x20
fmsub.d f16, f16, f17, f20, rtz
csrrs x19, fflags, x0
fence.i
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x19, x20, (x10)
fcvt.l.d x17, f20, dyn
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 12(x8)
csrrs x17, fflags, x0
li x15, 653831377649742596
csrrs x14, instret, x15
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 12(sp)
li x17, 0 # SDModel boundary_value: integer boundary operand
bseti x14, x17, 15
csrrwi x14, frm, 12
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x16, x19, x15
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 15(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f13, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x19, x18, x14
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x15, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f20, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
srliw x13, x16, 20
fcvt.d.lu f13, x13, rtz
csrrs x14, fflags, x0
fleq.d x18, f14, f17
csrrs x13, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x13, x15, x16
li x10, 2415919067
amomax.w.aq x20, x15, (x10)
fleq.s x18, f15, f20
csrrs x14, fflags, x0
fltq.d x20, f19, f17
csrrs x20, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x17, x13, 3
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f16, f14, f13, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmax.s f17, f19, f18
csrrs x19, fflags, x0
addiw x13, x14, -209
fround.s f19, f13, dyn
csrrs x20, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x13, x15
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x20, x16
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 6(x9)
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsub.s f18, f15, f13, rdn
csrrs x17, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
addi x15, x20, -1893
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
sext.b x14, x17
li x9, 2415919059
fsw f19, 16(x9)
csrrs x14, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
clzw x19, x18
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x15, x18, x14
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 3(x8)
fmaxm.d f17, f19, f19
csrrs x16, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x14, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f18, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bset x20, x20, x16
li x17, -1 # SDModel boundary_value: integer boundary operand
srl x20, x17, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f15, f19, f14, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
clzw x17, x13
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x14, 6
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2556373779 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 31332775 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f13, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f14, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919032
sd x15, 5(x11)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f15, f16, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x19, x17, x14
fmin.d f20, f20, f20
csrrs x18, fflags, x0
c.nop
li x15, 0 # SDModel boundary_value: integer boundary operand
sext.h x15, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 5(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f14, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x13, x13, x15
fadd.s f13, f16, f16, dyn
csrrs x16, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x17
csrrs x13, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x13, x17, (x9)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
sh2add x20, x13, x19
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f16, f13, f19, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x18, x20, x14
fleq.d x13, f18, f19
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x15, x15, (x10)
srlw x13, x15, x16
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x13
csrrs x18, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x17, x17, x18
fltq.s x19, f16, f19
csrrs x16, fflags, x0
li x2, 2415919063
c.sdsp x13, 8(sp)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srl x13, x19, x19
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x19, rdn
csrrs x17, fflags, x0
fence.i
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x15, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919070
amoswap.d.aq x19, x13, (x12)
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f19, f13, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.lui x20, 0xffff4
sltiu x19, x13, -728
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x15, x18, 1834
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 0(x12)
csrrs x13, fflags, x0
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 13(x11)
csrrs x17, fflags, x0
fsgnjx.d f20, f13, f19
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x14, x15, x15
li x2, 2415919037
c.sdsp x18, 0(sp)
sext.b x15, x19
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
min x13, x18, x16
fnmadd.s f16, f20, f13, f19, dyn
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f18, f14, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.li x18, -6
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x13, x19
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x19, 8(sp)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x16, x15
li x12, 2415919055
fsw f18, 13(x12)
csrrs x18, fflags, x0
li x10, 2415919072
amoxor.d.rl x14, x15, (x10)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x19, x13
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x19, x19, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f19, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x19, 0(x12)
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 14(x10)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x17, x18
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x20, x20
c.addw x13, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f20, f19, f16, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x13, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f18, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.lui x14, 0xe
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 7(x10)
csrrs x19, fflags, x0
fence.i
fence.i
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
or x20, x17, x18
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x13, x14
fence io, rw
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x17, x20, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f13, f15, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f15, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919034
amoadd.w.rl x13, x19, (x9)
li x12, 2415919038
amoor.w.rl x16, x18, (x12)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x18, x15, 6
li x8, 2415919062
amominu.d.rl x13, x13, (x8)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x16, dyn
csrrs x20, fflags, x0
li x8, 2415919061
lh x16, 15(x8)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x15, x16, (x11)
li x17, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x17
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f15, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.tso
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 9(x12)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x19, x17, x13
clzw x19, x18
li x20, -491942922417341271
csrrs x20, dscratch1, x20
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x20, x15, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f15, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x14
csrrs x18, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x14, 16(sp)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x18, x16
li x9, 2415919036
amoxor.d.aq x16, x18, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f19, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919052
c.ldsp x16, 8(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f20, f19, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x20, x13, (x11)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x14, dyn
csrrs x15, fflags, x0
fltq.d x16, f17, f14
csrrs x19, fflags, x0
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x13, 2(x10)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x18, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
binvi x20, x13, 28
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mul x15, x18, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x20, x14, x14
li x14, -1 # SDModel boundary_value: integer boundary operand
c.or x15, x14
li x11, 2415919067
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x15, x19, (x11)
divw x18, x19, x17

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