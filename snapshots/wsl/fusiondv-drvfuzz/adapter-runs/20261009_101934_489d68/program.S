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
li x13, 0xc0ffba352d8c0036
li x14, 0x5827cf6e0cdce531
li x15, 0xf2b7ca5d0b570f1
li x16, 0xcb2cacb12c474ac8
li x17, 0xf22946d54165d09d
li x18, 0x99d659e69810bd3f
li x19, 0x96b60b493a72eb83
li x20, 0x5780c3b2da1c4d77
li x8, 0x4dd1e27faee0efcc
fmv.d.x f13, x8
li x8, 0xed4b1f6b3c1e78de
fmv.d.x f14, x8
li x8, 0xcbf7dbbaff005ee
fmv.d.x f15, x8
li x8, 0x7a8a6723f0744ca8
fmv.d.x f16, x8
li x8, 0x7a42f97db4639d44
fmv.d.x f17, x8
li x8, 0xeab5a9bfd289a05b
fmv.d.x f18, x8
li x8, 0x9ad9240ba3c59bf2
fmv.d.x f19, x8
li x8, 0xb27eff7ac1833bf5
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe9c25165fa57d0f0
sd x10, 0(x9)
li x10, 0x54b078a7cfd4ed82
sd x10, 8(x9)
li x10, 0xd4a1f942abe7797d
sd x10, 16(x9)
li x10, 0xaa1ac235dfec4e5f
sd x10, 24(x9)
li x10, 0x8b89ef4cccb368d7
sd x10, 32(x9)
li x10, 0xf644b51070ed473d
sd x10, 40(x9)
li x10, 0xd396cbdce3f0a01
sd x10, 48(x9)
li x10, 0x1cd6b75e62a81b7
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fcvt.w.s x13, f19, rmm
csrrs x20, fflags, x0
li x17, -6730463666065083732
csrrw x19, dpc, x17
li x14, -1 # SDModel boundary_value: integer boundary operand
c.mv x15, x14
fcvt.wu.d x18, f16, rne
csrrs x18, fflags, x0
fence.tso
li x11, 2415919068
li x20, -1 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x20, x14, (x11)
fnmadd.d f20, f14, f14, f18, dyn
csrrs x13, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x19, x16, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
mulhu x20, x20, x19
c.ebreak
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fltq.s x19, f19, f16
csrrs x13, fflags, x0
li x11, 2415919032
amoor.w.aq x17, x19, (x11)
c.and x15, x14
fnmadd.d f15, f14, f18, f14, rtz
csrrs x14, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
binvi x17, x14, 44
fmin.s f19, f13, f20
csrrs x19, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x13, x18, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f19, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.l f13, x19, rmm
csrrs x15, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
srai x15, x15, 42
fence.i
srlw x13, x16, x14
fcvt.lu.s x13, f19, rne
csrrs x18, fflags, x0
sh3add.uw x15, x13, x19
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 13(x9)
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 2(x8)
fadd.d f20, f16, f18, rtz
csrrs x17, fflags, x0
divuw x14, x19, x15
c.and x14, x15
li x12, 2415919064
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x13, x16, (x12)
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f20, f18, f15, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrsi x18, mtval2, 6
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x17, dyn
csrrs x17, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
addiw x19, x19, -309
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x13, x17, (x8)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x14, x15, 1
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x17, x14
fltq.s x19, f16, f18
csrrs x14, fflags, x0
add.uw x13, x13, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f19, f14, f19, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x15, x13, x15
li x9, 2415919067
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x14, x16, (x9)
fcvt.d.lu f15, x13, dyn
csrrs x19, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x17
csrrs x13, fflags, x0
flt.d x13, f17, f19
csrrs x19, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 0(x11)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x16, x15, x15
fcvt.d.wu f20, x18
csrrs x18, fflags, x0
fmsub.d f19, f18, f20, f19, rdn
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x16, x16, (x10)
c.xor x13, x13
li x11, 2415919063
amoxor.w.aqrl x18, x20, (x11)
sh3add x16, x13, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f13, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
binv x13, x20, x16
li x18, 0 # SDModel boundary_value: integer boundary operand
mulh x17, x18, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
c.andi x14, 19
sh1add x20, x15, x20
fcvt.d.s f19, f14
csrrs x17, fflags, x0
fminm.s f20, f13, f19
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f17, f15, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add x14, x13, x18
sltiu x13, x19, 1398
li x10, 2415919034
flw f20, 6(x10)
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x19, x13, (x12)
li x8, 2415919038
amominu.w.aqrl x19, x13, (x8)
li x18, 1 # SDModel boundary_value: integer boundary operand
mulhsu x17, x18, x19
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 8(x11)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclri x17, x19, 31
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f16, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.tso
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x13, x17
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x14, x14
fence.tso
csrrsi x19, time, 14
fence.i
li x9, 2415919040
c.ld x13, 16(x9)
add.uw x19, x20, x14
srliw x16, x13, 11
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f13, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 12(x10)
li x9, 2415919059
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x20, x13, (x9)
froundnx.d f13, f19, dyn
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f13, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
sub x15, x18, x20
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x16
csrrs x15, fflags, x0
fminm.s f18, f13, f14
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f16, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f20, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sh1add x17, x17, x17
feq.s x14, f16, f17
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f19, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.addi16sp sp, 16
bclri x17, x14, 18
fcvt.w.s x18, f17, rdn
csrrs x20, fflags, x0
bclr x15, x13, x15
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x13, x18, (x11)
fmaxm.s f16, f17, f18
csrrs x16, fflags, x0
fsgnjx.d f17, f13, f16
csrrs x16, fflags, x0
fclass.s x15, f20
csrrs x18, fflags, x0
fli.s f13, 8.0
csrrs x19, fflags, x0
feq.d x18, f20, f17
csrrs x15, fflags, x0
ctz x17, x17
sra x18, x14, x14
fmul.d f18, f14, f20, rdn
csrrs x18, fflags, x0
cpopw x19, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f20, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.addiw x14, 1
bset x20, x16, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fminm.s f18, f15, f20
csrrs x20, fflags, x0
li x12, 2415919066
amoxor.w.aqrl x18, x20, (x12)
srlw x20, x20, x18
c.ebreak
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x19, x19, 41
slliw x19, x20, 8
mulhsu x17, x16, x17
srl x18, x13, x15
div x13, x18, x16
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x18, x19
li x10, 2415919062
amominu.w.rl x17, x17, (x10)
fclass.s x18, f20
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f19, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.srai x13, 33
li x11, 2415919055
lb x19, 9(x11)
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 15(x11)
li x15, 1 # SDModel boundary_value: integer boundary operand
c.and x15, x15
sh2add x14, x16, x13
fcvt.s.wu f14, x20, rtz
csrrs x20, fflags, x0
fli.s f13, 16.0
csrrs x16, fflags, x0
zext.h x15, x19
fence.i
fcvt.l.s x15, f14, rne
csrrs x15, fflags, x0
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x19, 9(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclri x18, x16, 49
fcvt.lu.s x18, f15, rtz
csrrs x15, fflags, x0
slt x18, x20, x19
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f16, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.d.l f20, x13, dyn
csrrs x16, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x13, x20, x17
feq.s x17, f18, f16
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f18, f15, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919057
c.sw x14, 8(x9)
fmsub.d f17, f16, f15, f16, rmm
csrrs x15, fflags, x0
lui x16, 643072
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x16, x16
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x15, 15(x12)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x20, x16, 21
cpopw x13, x15
fence w, orw
li x9, 2415919057
lbu x19, 14(x9)
fence orw, ir
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x14
csrrs x13, fflags, x0
mulhu x15, x13, x13
fmul.d f15, f18, f19, rup
csrrs x14, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f19, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.lu.d x17, f15, rmm
csrrs x18, fflags, x0
fltq.d x19, f13, f16
csrrs x20, fflags, x0
li x11, 2415919069
ld x20, 0(x11)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x19, x19
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x13, 0(sp)
li x8, 2415919071
li x20, 1 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x20, x16, (x8)
li x14, -1 # SDModel boundary_value: integer boundary operand
mul x18, x14, x20
li x9, 2415919069
sd x18, 15(x9)
li x11, 2415919056
amoxor.w x16, x18, (x11)
divu x15, x13, x17
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x14, 36
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f14, f17, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fnmadd.s f14, f17, f17, f19, dyn
csrrs x14, fflags, x0
slti x17, x14, -509
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3434512423 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3486038241 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f13, f14, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
min x14, x19, x15
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x13, x15, x15
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f20, f19, f13, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919062
c.ldsp x17, 0(sp)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x20, x16, x19
c.addw x13, x14
binv x15, x20, x14
fence.i
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclri x19, x20, 13
li x12, 2415919068
amomaxu.w.aqrl x15, x13, (x12)
and x14, x17, x17
fminm.s f19, f13, f18
csrrs x14, fflags, x0
fltq.s x15, f14, f14
csrrs x15, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x14, x17, x17
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x19
csrrs x14, fflags, x0
lui x15, 417792
fmax.s f16, f16, f20
csrrs x15, fflags, x0
fnmsub.d f20, f13, f13, f13, rmm
csrrs x13, fflags, x0
li x11, 2415919032
sd x20, 1(x11)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
xor x19, x15, x18
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x13, x16, (x12)
fmv.d.x f16, x19
csrrs x17, fflags, x0
fnmsub.s f15, f13, f19, f17, rup
csrrs x14, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x14, x14, (x9)
fence.tso
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
xori x13, x13, 1790
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x17, 51
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x17, rdn
csrrs x20, fflags, x0
fcvt.w.d x15, f18, rmm
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.andi x13, 24
fmaxm.s f19, f20, f20
csrrs x17, fflags, x0
fltq.d x17, f13, f20
csrrs x15, fflags, x0
fmin.d f15, f18, f16
csrrs x15, fflags, x0
fence.i
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 8(sp)
lui x16, 819200
fround.s f13, f16, dyn
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
ori x15, x14, 1389
ctzw x16, x14
fence or, or
sra x18, x13, x13
li x11, 2415919061
amomax.d.aqrl x15, x15, (x11)
sh1add x17, x20, x15
c.slli x14, 55
li x16, 0 # SDModel boundary_value: integer boundary operand
bset x19, x16, x19
c.ebreak
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f17, f16, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f15, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x16, x13, x20
max x19, x18, x14
addi x15, x20, 1570
li x12, 2415919063
c.sd x13, 16(x12)
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
addw x16, x14, x17
fmv.w.x f14, x13
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f16, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
c.addiw x17, 4
fnmsub.d f17, f18, f16, f19, dyn
csrrs x18, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x18, x19
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
fcvt.w.s x14, f19, dyn
csrrs x15, fflags, x0
mulhsu x20, x14, x13
fclass.s x14, f20
csrrs x14, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
clz x14, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x19, x14, 37
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f18, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -3040531045367449953 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -7126563818108072624 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f17, f18, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919071
amoadd.d.aq x18, x19, (x8)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x15, x14
fleq.s x18, f16, f13
csrrs x17, fflags, x0
rem x20, x16, x18
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x20, x14
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x13, x20
li x12, 2415919041
fsw f15, 16(x12)
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x20, x16, x18
li x12, 2415919034
amoxor.w x16, x13, (x12)
addiw x18, x14, 113
remu x16, x14, x16
li x8, 2415919045
amoswap.d x15, x16, (x8)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x20, 8(sp)
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f14, f20, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fround.s f20, f19, rtz
csrrs x15, fflags, x0
li x12, 2415919038
li x14, 0 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x14, x19, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919043
amomaxu.d.aq x18, x17, (x9)
li x14, 1 # SDModel boundary_value: integer boundary operand
xori x20, x14, -360
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
srai x20, x20, 18
li x11, 2415919072
amoswap.d x20, x13, (x11)
li x12, 2415919057
amomaxu.w x17, x13, (x12)
li x12, 2415919052
amoand.d.aqrl x14, x14, (x12)
fltq.s x16, f13, f19
csrrs x16, fflags, x0
li x9, 2415919058
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x15, x13, (x9)
sh1add x14, x18, x15
fcvt.d.s f16, f18
csrrs x20, fflags, x0
remw x13, x15, x16
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 11(x9)
fnmsub.d f20, f18, f20, f13, dyn
csrrs x16, fflags, x0
fence.i
srliw x16, x19, 31
fmin.s f17, f17, f13
csrrs x13, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x17, x16, x16
fmax.d f18, f19, f16
csrrs x18, fflags, x0
li x8, 2415919070
amomax.d.aq x15, x16, (x8)
binv x19, x17, x18
c.li x18, 16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f19, f13, f19, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
bclr x20, x15, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f16, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x20, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f16, f14, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
froundnx.d f15, f14, rtz
csrrs x17, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x19, x15, (x9)
fsub.s f18, f14, f14, dyn
csrrs x17, fflags, x0
fsub.d f20, f15, f15, rne
csrrs x20, fflags, x0
fminm.s f19, f17, f18
csrrs x13, fflags, x0
li x2, 2415919062
c.sdsp x20, 0(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919060
c.lwsp x17, 8(sp)
remw x15, x17, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f16, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.lu.d x19, f19, rtz
csrrs x17, fflags, x0
fmaxm.s f17, f14, f18
csrrs x13, fflags, x0
ori x14, x16, 1786
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f14, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.s x14, f17, f17
csrrs x13, fflags, x0
li x11, 2415919062
amominu.w x19, x18, (x11)
fsgnj.s f15, f15, f13
csrrs x14, fflags, x0
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 4(x12)
li x20, 0 # SDModel boundary_value: integer boundary operand
sh2add x17, x20, x14
fnmadd.d f17, f17, f17, f16, rne
csrrs x18, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x13, x19, 39
fence.i
li x13, 1 # SDModel boundary_value: integer boundary operand
binvi x17, x13, 50
fmv.x.d x14, f18
csrrs x20, fflags, x0
c.addw x13, x14
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binv x13, x17, x19
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x18, x15
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
max x14, x19, x15
fence ir, ior
bset x18, x13, x17
fround.s f15, f14, rmm
csrrs x15, fflags, x0
sh1add.uw x20, x19, x20
sh2add.uw x13, x15, x17
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f13, f20, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnjx.s f18, f19, f15
csrrs x19, fflags, x0
max x18, x19, x13
fcvt.s.w f16, x18, dyn
csrrs x17, fflags, x0
fsgnjx.s f15, f15, f13
csrrs x13, fflags, x0
add.uw x14, x16, x13
c.addw x14, x15
fnmadd.d f19, f13, f15, f15, rdn
csrrs x18, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x16, x18
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x19, x19
bseti x14, x13, 47
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x18, x20, x14
fence.i
fcvt.s.lu f13, x16, rdn
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
sub x14, x16, x15
li x18, 0 # SDModel boundary_value: integer boundary operand
minu x19, x18, x13
fnmsub.s f19, f16, f19, f16, dyn
csrrs x19, fflags, x0
li x10, 2415919072
amomax.d.rl x19, x16, (x10)
li x12, 2415919053
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x17, x20, (x12)
fleq.s x19, f15, f19
csrrs x20, fflags, x0
fmin.s f13, f18, f16
csrrs x13, fflags, x0
srai x14, x18, 41
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x18, x18, 28
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x17, x14, x20
fcvt.s.wu f17, x17, rdn
csrrs x13, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x16, x13
lui x18, 36864
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
clz x15, x14
li x8, 2415919053
li x19, -1 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x19, x16, (x8)
fcvt.s.w f13, x17, dyn
csrrs x16, fflags, x0
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x19, x17
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x13, x14
fmsub.d f14, f19, f19, f18, rne
csrrs x17, fflags, x0
fmv.x.w x17, f19
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x14, dyn
csrrs x19, fflags, x0
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x14, 4(x11)
fltq.s x16, f15, f20
csrrs x15, fflags, x0
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 10(x11)
srlw x20, x15, x17
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x17, x19, x13
li x13, -1 # SDModel boundary_value: integer boundary operand
c.or x15, x13
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 8(x11)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x18, 6
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x19, x19, -977
fdiv.s f20, f16, f13, rdn
csrrs x15, fflags, x0
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 9(x8)
fleq.d x13, f15, f16
csrrs x15, fflags, x0
c.lui x17, 0xfffe8
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x17
csrrs x19, fflags, x0
fclass.d x14, f19
csrrs x19, fflags, x0
fmaxm.s f20, f16, f16
csrrs x14, fflags, x0
fmaxm.s f17, f13, f20
csrrs x14, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x19, 0(sp)
ctz x17, x17
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add x19, x13, x16
fround.s f17, f17, dyn
csrrs x14, fflags, x0
fence rw, i
li x11, 2415919069
ld x16, 16(x11)
li x2, 2415919071
c.ldsp x17, 8(sp)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x13, x18
mulhsu x20, x20, x20
fence ir, io
li x2, 2415919063
c.sdsp x13, 8(sp)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x20, x14, (x11)
li x10, 2415919034
fsw f19, 4(x10)
csrrs x18, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clzw x14, x19
sltu x16, x20, x15
fdiv.s f20, f18, f20, rtz
csrrs x13, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
ctzw x14, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f15, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f19, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f13, 16(x12)
csrrs x14, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
bclri x14, x14, 48
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x15, x13, x20
bclri x14, x14, 48
rem x14, x17, x16
c.and x15, x15
fmul.s f16, f19, f14, rmm
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2997589082414028076 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 5549716115826137965 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f13, f17, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
sext.h x18, x18
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x13, x15, x17
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x15, 25
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x19, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f15, f18, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsub.s f15, f14, f14, rtz
csrrs x17, fflags, x0
feq.s x19, f15, f13
csrrs x16, fflags, x0
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 10(x10)
fli.s f17, 0x1.0p-4
csrrs x15, fflags, x0
fleq.d x19, f18, f14
csrrs x15, fflags, x0
binv x14, x15, x14
li x14, -1 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x13, x17, x18
divw x20, x14, x14
sltu x16, x16, x15
fsqrt.d f16, f13, rmm
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f20, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.w.d x14, f14, rtz
csrrs x18, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x13, x13
li x16, 0 # SDModel boundary_value: integer boundary operand
sh1add x18, x16, x13
li x12, 2415919068
sh x17, 3(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f20, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
addi x18, x15, 409
li x11, 2415919065
amomax.d.rl x18, x15, (x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f20, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f20, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919037
lhu x14, 5(x12)
add x20, x17, x20
zext.h x19, x17
li x18, 0 # SDModel boundary_value: integer boundary operand
slli.uw x17, x18, 14
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x15, x17, x19
sh3add.uw x19, x19, x18
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x20, x17, (x11)
fence.i
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
slli x14, x15, 24
fltq.d x20, f16, f19
csrrs x13, fflags, x0
fdiv.d f13, f14, f20, rtz
csrrs x15, fflags, x0
li x11, 2415919065
fld f16, 13(x11)
csrrs x20, fflags, x0
ori x19, x15, -278
c.srli x13, 44
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x17, -16
li x10, 2415919049
sb x17, 10(x10)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
min x17, x18, x18
li x15, 0 # SDModel boundary_value: integer boundary operand
orc.b x19, x15
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x17, x16, 28
fence.i
fsub.s f13, f20, f18, dyn
csrrs x15, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x20, rne
csrrs x19, fflags, x0
c.li x17, -27
li x20, 0 # SDModel boundary_value: integer boundary operand
c.addi x20, 26
srl x14, x17, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f19, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fround.d f15, f13, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f14, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.addi16sp sp, 16
li x19, 0 # SDModel boundary_value: integer boundary operand
c.addi x19, 17
c.or x14, x13
mulh x14, x19, x14
fmul.d f15, f19, f19, dyn
csrrs x15, fflags, x0
srl x16, x14, x20
fcvt.w.d x20, f15, rmm
csrrs x17, fflags, x0
divw x13, x13, x19
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f19, 15(x12)
csrrs x18, fflags, x0
fence.tso
li x10, 2415919071
amoxor.d.rl x15, x17, (x10)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x18, x19
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x14, x15, (x10)
froundnx.d f18, f18, rmm
csrrs x18, fflags, x0
fcvt.w.d x14, f20, rup
csrrs x17, fflags, x0
bclri x15, x14, 56
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f16, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
feq.d x16, f15, f14
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x13, x17, 1961
mulhsu x16, x19, x14
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x18, x20, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x17, x18, 3
srliw x19, x16, 15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x20, x15, (x9)
fmin.d f16, f16, f17
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x15, x13, 326
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sub x17, x20, x19
divuw x18, x14, x16
li x12, 2415919038
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x14, x15, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f18, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 0(x10)
csrrs x14, fflags, x0
sltu x16, x18, x15
slti x17, x18, 1354
c.mv x14, x15
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x15, x15, x17
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 14(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f15, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 15(x8)
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x14, 2(x9)
fmv.x.w x17, f15
csrrs x15, fflags, x0
flt.s x19, f20, f17
csrrs x14, fflags, x0
fsqrt.s f16, f13, rne
csrrs x19, fflags, x0
fence.i
andi x18, x16, -1461
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.s x16, f18, f17
csrrs x14, fflags, x0
ctzw x13, x14
feq.s x15, f13, f16
csrrs x15, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x20, dyn
csrrs x16, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x19, x20, x17
fence iow, iorw
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 16(sp)
li x18, 1 # SDModel boundary_value: integer boundary operand
mulhsu x14, x18, x14
fnmadd.d f13, f20, f17, f13, rmm
csrrs x20, fflags, x0
fdiv.d f18, f18, f16, rdn
csrrs x16, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
slti x20, x19, -1451
li x18, 1 # SDModel boundary_value: integer boundary operand
sllw x15, x18, x16
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x15, x14
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
addi x19, x20, -1378
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x20, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x13
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f16, f14, f20, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
flt.s x20, f15, f18
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x19, x16, (x12)
li x12, 2415919049
lbu x20, 14(x12)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x13, x15, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919070
amoand.w x15, x13, (x11)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
clz x13, x13
fsgnj.s f20, f16, f16
csrrs x19, fflags, x0
c.li x15, -3
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f14, 1(x11)
csrrs x13, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x16, x15, x17
c.nop
li x14, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x14, x16
sraiw x16, x15, 4
fmax.d f17, f19, f20
csrrs x18, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x14, 37
ctz x15, x15
srli x19, x19, 15
andi x16, x19, -1057
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x13, x14, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f16, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
slt x18, x19, x19
csrrci x19, dpc, 19
c.li x17, 9
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x15, 13(x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2207620934 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1106585884 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f19, f17, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.addiw x17, -11
slt x20, x19, x19
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f16, f13, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.srai x15, 24
fsgnj.s f13, f18, f18
csrrs x20, fflags, x0
andi x16, x13, -105
li x14, -1 # SDModel boundary_value: integer boundary operand
addw x15, x14, x14
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x19, x15
xori x19, x19, -1659
li x11, 2415919060
amomax.d.aqrl x13, x17, (x11)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
and x16, x16, x19
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 6(x8)
csrrs x14, fflags, x0
fence.i
li x8, 2415919052
fsd f15, 5(x8)
csrrs x19, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x15, 48
li x9, 2415919068
amoswap.d x14, x19, (x9)
li x20, 5865915870643400828
li x20, 1 # SDModel boundary_value: integer boundary operand
csrrc x19, time, x20
fmin.d f17, f19, f17
csrrs x13, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x15, x14, (x12)
fround.d f13, f17, dyn
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
froundnx.s f14, f20, dyn
csrrs x14, fflags, x0
fence ow, ior
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x19, 13
sub x13, x16, x15
c.and x14, x14
li x12, 2415919048
amomaxu.d.aqrl x18, x16, (x12)
c.lui x18, 0x1b
li x2, 2415919050
c.sdsp x15, 8(sp)
or x15, x15, x19
li x2, 2415919072
c.ldsp x19, 8(sp)
fdiv.d f19, f19, f15, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f16, f17, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919065
lwu x13, 1(x11)
clz x16, x16
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 5(x8)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x19, x15, x17
sh2add x16, x14, x13
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x15, x15
slli.uw x16, x13, 18
feq.d x14, f15, f16
csrrs x19, fflags, x0
sh3add x20, x15, x19
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x19, x13, x20
fround.s f20, f17, rtz
csrrs x14, fflags, x0
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 6(x11)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x18, x18
ctz x15, x14
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 10(x11)
fcvt.w.s x14, f20, rne
csrrs x18, fflags, x0
xor x13, x13, x16
fleq.d x19, f16, f16
csrrs x19, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
cpop x15, x17
li x12, 2415919056
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x14, x18, (x12)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x14, 61
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x17, x17, x15
c.addiw x19, -22
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x17, x15, x13
li x11, 2415919033
sh x18, 2(x11)
li x10, 2415919068
sb x18, 3(x10)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x18, x13, (x12)
srli x14, x17, 60
froundnx.s f15, f14, dyn
csrrs x15, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
maxu x16, x18, x15
li x10, 2415919057
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x16, x19, (x10)
fmul.d f19, f16, f16, dyn
csrrs x17, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srl x16, x19, x16
c.lui x20, 0x18
fadd.d f19, f20, f17, dyn
csrrs x16, fflags, x0
sra x15, x15, x17
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
slt x20, x13, x16
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
addw x18, x13, x20
fnmsub.s f17, f14, f18, f14, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f19, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
binv x16, x19, x20
fadd.d f18, f19, f19, dyn
csrrs x20, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
or x16, x13, x13
li x11, 2415919045
c.lw x14, 12(x11)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x20, dyn
csrrs x17, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x13, x13
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x16, 7
fminm.s f19, f19, f15
csrrs x20, fflags, x0
li x8, 2415919067
amomax.w.aq x20, x16, (x8)
li x12, 2415919060
sh x19, 3(x12)
fcvt.d.l f17, x17, dyn
csrrs x18, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x16, x14, (x10)
fclass.d x19, f17
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f17, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
sraw x15, x14, x19
froundnx.d f15, f18, dyn
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
sltiu x14, x16, 1617
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
xor x14, x19, x13
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x14, x14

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