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
li x13, 0x3f5bec85464bc5c5
li x14, 0xf40eeb9c084e437a
li x15, 0x18a6dc1b97c5d695
li x16, 0x5dfd117d01ab3dc8
li x17, 0x1f30390d66ba2058
li x18, 0x5ded659c7513d9fe
li x19, 0x5edcb03f3253562c
li x20, 0x3a51d5b0f8916c23
li x8, 0x7295497feecd905d
fmv.d.x f13, x8
li x8, 0xb54fd73bb70cc61f
fmv.d.x f14, x8
li x8, 0x1c86584068fac239
fmv.d.x f15, x8
li x8, 0x3efdc9a5c645b13c
fmv.d.x f16, x8
li x8, 0xfdc041e006d649ca
fmv.d.x f17, x8
li x8, 0x3cec26901ab278d1
fmv.d.x f18, x8
li x8, 0x62e1f68c51ff788
fmv.d.x f19, x8
li x8, 0x692ec200bf7d200b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd20012815ca636aa
sd x10, 0(x9)
li x10, 0x1a097f9638e6cbb1
sd x10, 8(x9)
li x10, 0xc04777f8d1865928
sd x10, 16(x9)
li x10, 0x716b9fd4fe588b88
sd x10, 24(x9)
li x10, 0xb6a9792a1ddcff3b
sd x10, 32(x9)
li x10, 0x8b4e3e349f167746
sd x10, 40(x9)
li x10, 0x8eddfc3394620ada
sd x10, 48(x9)
li x10, 0x4e656a4698548ffc
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
add.uw x17, x20, x19
c.nop
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x19, 1 # SDModel boundary_value: integer boundary operand
add x15, x19, x13
fli.d f17, 0.3125
csrrs x19, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
mul x20, x20, x14
li x17, 0 # SDModel boundary_value: integer boundary operand
slli.uw x13, x17, 59
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 4(sp)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x19, x20, 971
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x16, x16, x15
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
xori x18, x13, 199
srl x13, x13, x16
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x14, x15, -123
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x15, x18, (x9)
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 12(sp)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x17, 14
sraiw x20, x19, 5
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f19, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f17, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
slt x20, x16, x19
fmadd.s f20, f20, f17, f19, dyn
csrrs x15, fflags, x0
fminm.d f18, f17, f13
csrrs x17, fflags, x0
li x11, 2415919054
sb x15, 12(x11)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f19, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
xori x20, x20, 1235
fmax.s f19, f18, f13
csrrs x19, fflags, x0
bseti x16, x16, 44
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.addi x15, -24
flt.d x20, f16, f17
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
or x15, x14, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f14, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
lui x18, 524288
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 15(x8)
li x12, 2415919072
c.ld x14, 16(x12)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x14, x20
binv x13, x16, x20
fltq.s x14, f13, f17
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.and x14, x15
fcvt.w.s x17, f20, rmm
csrrs x15, fflags, x0
slti x14, x20, -1027
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f20, f18, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
sra x20, x13, x18
subw x16, x17, x20
add x15, x16, x18
fclass.d x20, f19
csrrs x19, fflags, x0
c.xor x13, x15
fence.i
div x20, x18, x14
fsgnj.s f18, f16, f20
csrrs x17, fflags, x0
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
min x13, x14, x15
fnmsub.d f18, f17, f20, f17, rmm
csrrs x18, fflags, x0
sh1add x14, x14, x18
srlw x13, x17, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x17, x19, x20
fcvt.l.s x15, f19, rdn
csrrs x14, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x19, x13, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsub.s f14, f16, f13, rup
csrrs x16, fflags, x0
divu x19, x18, x14
addiw x14, x13, -1798
c.xor x14, x14
feq.d x16, f18, f20
csrrs x16, fflags, x0
binvi x14, x16, 42
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2982799360 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 810340583 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f14, f15, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f18, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919069
c.sw x14, 16(x10)
li x12, 2415919035
amoadd.d x14, x15, (x12)
lui x15, 397312
fsgnj.d f17, f19, f19
csrrs x16, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
srli x18, x20, 17
fsub.s f16, f19, f13, dyn
csrrs x17, fflags, x0
froundnx.s f13, f15, dyn
csrrs x14, fflags, x0
c.andi x15, 25
fleq.s x16, f19, f18
csrrs x20, fflags, x0
c.nop
fcvt.s.l f17, x13, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f18, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f15, f14, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
max x18, x18, x15
fnmadd.d f18, f13, f20, f20, rup
csrrs x17, fflags, x0
c.ebreak
fmv.x.d x18, f15
csrrs x17, fflags, x0
mulhu x19, x15, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f17, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x14, 31
fcvt.lu.s x19, f14, rup
csrrs x20, fflags, x0
li x11, 2415919033
amoswap.w.aqrl x20, x19, (x11)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w x18, x19, (x10)
fsgnjn.d f18, f15, f20
csrrs x15, fflags, x0
srli x17, x15, 18
li x14, 0 # SDModel boundary_value: integer boundary operand
c.add x20, x14
fcvt.wu.s x15, f14, dyn
csrrs x16, fflags, x0
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f17, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x13, x17, x16
c.addi16sp sp, 16
fsqrt.s f20, f20, dyn
csrrs x20, fflags, x0
bexti x16, x16, 18
flt.s x15, f14, f13
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.xor x15, x14
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x16, x19, 15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919050
sh x19, 4(x9)
sh1add.uw x14, x18, x16
srli x20, x16, 52
li x18, -1 # SDModel boundary_value: integer boundary operand
minu x18, x18, x15
li x11, 2415919063
c.sd x14, 0(x11)
or x13, x13, x17
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x19, x17, x20
div x19, x13, x15
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x19, x19
fleq.s x14, f20, f15
csrrs x16, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
slli x13, x20, 31
c.slli x18, 18
li x8, 2415919065
amomaxu.w.aq x16, x18, (x8)
li x8, 2415919040
amoor.d.rl x16, x20, (x8)
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x19, x17
c.srai x14, 10
fnmsub.d f14, f13, f16, f14, rmm
csrrs x13, fflags, x0
sh3add x14, x16, x17
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x14, dyn
csrrs x20, fflags, x0
bclr x18, x20, x13
remu x20, x14, x15
fmsub.d f18, f16, f14, f20, dyn
csrrs x16, fflags, x0
li x9, 2415919032
amomaxu.w.rl x18, x14, (x9)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x17, x20, x16
fcvt.d.s f15, f13
csrrs x18, fflags, x0
fcvt.d.wu f18, x15
csrrs x13, fflags, x0
li x8, 2415919038
lh x18, 9(x8)
li x12, 2415919043
fsd f18, 13(x12)
csrrs x18, fflags, x0
sh2add.uw x18, x15, x19
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 10(x9)
fmaxm.s f13, f15, f16
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x16, x18, (x10)
fminm.s f16, f14, f14
csrrs x20, fflags, x0
c.lui x15, 0xffff5
sub x20, x13, x17
fdiv.d f16, f17, f15, dyn
csrrs x19, fflags, x0
bseti x13, x18, 42
add x15, x13, x15
li x9, 2415919033
amoswap.w.aq x13, x18, (x9)
srlw x13, x20, x19
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x14, 2(x11)
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x17, rmm
csrrs x20, fflags, x0
li x12, 2415919063
c.sd x14, 8(x12)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x15, x20, x17
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x16, 12(sp)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x13, x18, (x10)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
slt x17, x16, x13
fltq.d x16, f20, f14
csrrs x20, fflags, x0
fltq.s x15, f20, f17
csrrs x13, fflags, x0
sext.h x15, x20
li x11, 2415919059
lb x14, 4(x11)
minu x17, x18, x20
fcvt.l.d x15, f16, dyn
csrrs x14, fflags, x0
fleq.d x20, f13, f16
csrrs x16, fflags, x0
andi x18, x14, 59
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x17, x16, x13
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x15, x14, x19
fmaxm.d f20, f15, f13
csrrs x17, fflags, x0
fmax.s f13, f16, f16
csrrs x19, fflags, x0
srli x14, x16, 15
fmin.s f19, f15, f18
csrrs x20, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x15, x17
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x15, x14, x19
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x15, x18, 0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f16, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f19, f14, f13, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x13, x17, (x12)
fmul.d f17, f15, f17, rne
csrrs x20, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x18, dyn
csrrs x16, fflags, x0
mul x14, x16, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsqrt.s f16, f18, dyn
csrrs x16, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x18
csrrs x17, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x18, dyn
csrrs x19, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x15, x19, x13
sh1add.uw x16, x17, x16
fcvt.s.lu f19, x17, rne
csrrs x14, fflags, x0
c.lui x20, 0x6
fsqrt.s f14, f16, rtz
csrrs x19, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 8(x12)
addiw x16, x20, -610
fli.s f14, 0x1.0p-4
csrrs x18, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f16, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 13(x10)
bclri x15, x16, 23
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x18, 7(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f20, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x13, x17, (x8)
li x8, 2415919040
amoswap.d.rl x20, x13, (x8)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x15, x19, (x9)
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x16, 0(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f18, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.lui x14, 0xfffff
fnmadd.s f17, f17, f19, f14, dyn
csrrs x17, fflags, x0
fcvt.s.lu f16, x20, rmm
csrrs x19, fflags, x0
li x11, 2415919065
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x14, x19, (x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f18, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f19, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
or x14, x20, x16
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x15, x20
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x15, 14(x8)
li x10, 2415919064
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x18, x19, (x10)
c.li x18, 13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f17, f18, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919063
lw x19, 12(x11)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpop x18, x20
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x13, x13
li x14, 1 # SDModel boundary_value: integer boundary operand
maxu x17, x14, x14
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 4(x12)
feq.s x20, f20, f15
csrrs x17, fflags, x0
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 7(x11)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x20, x17, (x11)
srliw x15, x17, 8
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x18, x16, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
cpop x17, x13
c.addw x13, x14
li x13, 0 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f16, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulw x20, x13, x14
li x16, -5571375313826544826
csrrw x18, time, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmul.s f19, f18, f13, rtz
csrrs x15, fflags, x0
fence.i
sh2add.uw x19, x16, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x13, 5(x11)
ctzw x19, x16
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.rl x19, x17, (x8)
fle.d x20, f15, f16
csrrs x14, fflags, x0
fmaxm.d f14, f13, f18
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x17, x16, (x10)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x20
csrrs x16, fflags, x0
cpopw x16, x17
li x10, 2415919056
amoxor.w x17, x15, (x10)
bclr x15, x19, x19
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x19, x14, 1317
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 13(x11)
flt.d x20, f14, f14
csrrs x19, fflags, x0
li x8, 2415919032
flw f16, 0(x8)
csrrs x20, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x16, x20, (x11)
c.addi16sp sp, 16
sh2add.uw x20, x13, x14
ctzw x19, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f19, f13, f17, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
mulh x15, x18, x18
fli.d f13, 0x1.0p-4
csrrs x14, fflags, x0
fmv.d.x f14, x13
csrrs x14, fflags, x0
binvi x13, x17, 0
fence.i
csrrci x20, mscratch, 18
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f15, f19, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x16, x19, (x10)
li x16, 0 # SDModel boundary_value: integer boundary operand
sraw x15, x16, x18
li x19, 1 # SDModel boundary_value: integer boundary operand
ctz x16, x19
fcvt.w.s x17, f15, rdn
csrrs x20, fflags, x0
lui x19, 909312
li x19, 0 # SDModel boundary_value: integer boundary operand
mulw x18, x19, x20
fli.d f20, 16.0
csrrs x13, fflags, x0
fnmadd.s f13, f14, f16, f19, dyn
csrrs x14, fflags, x0
li x8, 2415919071
c.sw x15, 12(x8)
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x13, x14, x13
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
slli x13, x15, 44
fmsub.s f13, f13, f16, f20, rup
csrrs x13, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x16, x19, x19
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x17, x17, x17
fclass.s x17, f19
csrrs x16, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x19, x13
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x13, x17, 664
fence.i
lui x20, 565248
li x12, 2415919046
li x15, -1 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x15, x15, (x12)
fmaxm.s f18, f16, f16
csrrs x20, fflags, x0
fmaxm.d f13, f14, f14
csrrs x17, fflags, x0
remuw x19, x15, x19
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x19, x13, x15
li x14, -1 # SDModel boundary_value: integer boundary operand
or x16, x14, x15
binv x18, x20, x13
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
addi x16, x19, -1927
fdiv.s f14, f15, f16, dyn
csrrs x16, fflags, x0
fcvt.lu.s x18, f18, rdn
csrrs x17, fflags, x0
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x19, 14(x9)
remw x18, x20, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
bexti x20, x20, 28
fcvt.l.s x16, f14, dyn
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.andi x13, -10
c.ebreak
cpopw x19, x14
li x10, 2415919072
li x16, -1 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x16, x18, (x10)
li x20, -1 # SDModel boundary_value: integer boundary operand
xori x18, x20, 520
add.uw x15, x20, x14
li x10, 2415919050
sd x17, 8(x10)
froundnx.d f13, f14, rup
csrrs x14, fflags, x0
li x2, 2415919048
c.lwsp x15, 8(sp)
srlw x18, x19, x18
sext.h x20, x13
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.aq x15, x14, (x12)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x16, x19
sll x16, x20, x15
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 13(x8)
fmsub.d f13, f17, f13, f20, rtz
csrrs x19, fflags, x0
fsgnjn.d f20, f15, f16
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f13, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x14, x20, (x9)
cpopw x17, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f14, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
cpopw x17, x13
fmaxm.d f17, f17, f18
csrrs x20, fflags, x0
li x12, 2415919048
sb x15, 12(x12)
li x18, 0 # SDModel boundary_value: integer boundary operand
srli x19, x18, 55
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 12(sp)
sh3add.uw x19, x14, x20
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.rl x15, x17, (x11)
fmsub.s f19, f18, f18, f14, dyn
csrrs x15, fflags, x0
fmin.d f17, f19, f18
csrrs x20, fflags, x0
fence.i
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
slli x19, x17, 18
bclr x15, x18, x14
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 1(x10)
li x20, 0 # SDModel boundary_value: integer boundary operand
sh1add x13, x20, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f15, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
c.lui x13, 0xffff0
fclass.d x14, f14
csrrs x20, fflags, x0
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 2(x8)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x17, x14, x19
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x15, 29
minu x20, x19, x16
froundnx.d f19, f20, rne
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f14, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
li x10, 2415919052
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x14, x17, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f20, f19, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
orc.b x16, x15
fadd.s f16, f16, f16, rne
csrrs x14, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x13, x20
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x17, x14, (x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f19, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
sltu x15, x15, x15
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 7(x8)
fminm.s f18, f15, f17
csrrs x19, fflags, x0
fmin.d f17, f17, f19
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnjx.s f14, f14, f17
csrrs x19, fflags, x0
fround.d f14, f16, rne
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x20, 1 # SDModel boundary_value: integer boundary operand
srlw x18, x20, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f13, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x18, 8(sp)
li x9, 2415919057
amomin.d.rl x16, x18, (x9)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x15, x14
li x14, -1 # SDModel boundary_value: integer boundary operand
c.mv x17, x14
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x14, 8(x9)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x14, x15
sh2add x19, x17, x14
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x13, x16, (x9)
li x9, 2415919058
c.sw x15, 16(x9)
fle.s x13, f17, f15
csrrs x17, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x13, x20, -594
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.aq x15, x18, (x11)
fsgnjn.s f15, f15, f14
csrrs x13, fflags, x0
slti x15, x13, -26
sll x20, x16, x18
li x9, 2415919050
lhu x16, 15(x9)
li x8, 2415919035
lb x17, 16(x8)
c.nop
fnmsub.d f14, f15, f19, f18, dyn
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
li x10, 2415919066
fsd f16, 10(x10)
csrrs x14, fflags, x0
addw x17, x19, x19
fcvt.s.wu f17, x14, rup
csrrs x13, fflags, x0
c.or x15, x14
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x20, x19, -661
fleq.s x20, f15, f14
csrrs x15, fflags, x0
c.add x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
fence.i
li x16, 1 # SDModel boundary_value: integer boundary operand
and x14, x16, x19
fsgnjx.s f14, f15, f20
csrrs x16, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 16(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x20, x19, x16
addiw x16, x17, -796
c.subw x14, x14
fround.s f13, f19, dyn
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.andi x15, 16
c.add x20, x19
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x14, x13, x19
ctzw x20, x20
li x8, 2415919037
fld f19, 15(x8)
csrrs x20, fflags, x0
fminm.s f14, f18, f18
csrrs x16, fflags, x0
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x18, x20
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x16, x19
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x13, x20, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -7565767780599631310 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f16, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x17, x17, (x10)
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x15
csrrs x15, fflags, x0
fli.d f16, 1.5
csrrs x13, fflags, x0
fmv.x.d x15, f18
csrrs x13, fflags, x0
fsub.d f13, f16, f16, rne
csrrs x18, fflags, x0
fcvt.s.lu f15, x15, rdn
csrrs x19, fflags, x0
mulhu x16, x19, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fli.s f15, 0x1.0p-16
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 0(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f19, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x17, x16, 48
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x20, x19, x15
fsub.s f16, f16, f20, dyn
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
clzw x20, x15
flt.d x16, f20, f20
csrrs x19, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x13, rmm
csrrs x13, fflags, x0
feq.s x14, f15, f15
csrrs x13, fflags, x0
fround.s f19, f14, rne
csrrs x14, fflags, x0
fmul.s f19, f14, f14, rne
csrrs x13, fflags, x0
c.xor x14, x15
li x8, 2415919049
ld x18, 12(x8)
li x9, 2415919062
amoand.w.rl x15, x19, (x9)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x20, rdn
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f18, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x20, x19, (x10)
li x16, 0 # SDModel boundary_value: integer boundary operand
slli.uw x16, x16, 21
binvi x13, x20, 43
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 16(sp)
fcvt.d.w f17, x19
csrrs x15, fflags, x0
fmul.d f17, f13, f15, dyn
csrrs x17, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x14
csrrs x18, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x19, x13, (x9)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x17, x15, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f20, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.srli x14, 9
orc.b x18, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f15, f17, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
divu x13, x17, x14
li x8, 2415919060
c.ld x15, 16(x8)
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 15(x11)
csrrs x17, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x15, x15
fsub.s f14, f14, f14, dyn
csrrs x15, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x15, 44
li x11, 2415919032
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x17, x16, (x11)
xori x13, x14, -1871
fcvt.s.lu f17, x16, rup
csrrs x16, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
cpop x16, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -4895550763007617566 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -6100110240735207199 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f17, f15, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
andi x17, x14, 1352
sh1add.uw x17, x17, x13
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f16, 8(x11)
csrrs x17, fflags, x0
c.xor x13, x13
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x18, rne
csrrs x19, fflags, x0
fcvt.l.s x19, f20, dyn
csrrs x13, fflags, x0
fcvt.s.w f19, x14, dyn
csrrs x14, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpop x15, x15
fcvt.s.w f14, x15, rmm
csrrs x16, fflags, x0
c.addi x16, -22
fadd.s f16, f16, f18, dyn
csrrs x16, fflags, x0
fmv.x.w x20, f14
csrrs x13, fflags, x0
remuw x17, x18, x19
c.subw x15, x15
li x12, 2415919066
amoadd.d x17, x17, (x12)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x14, x14
fence.tso
or x15, x15, x18
fence.i
fcvt.d.lu f19, x15, rdn
csrrs x15, fflags, x0
li x8, 2415919044
lw x14, 1(x8)
mulw x20, x20, x13
max x20, x18, x20
addiw x16, x17, -800
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f14, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
sraw x15, x15, x13
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 3(x9)
c.lui x15, 0x1b
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x17, x20, x18
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x13, x14
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x19, dyn
csrrs x16, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x13, 8(sp)
sext.h x14, x14
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 3(x8)
fence.i
c.li x14, 4
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f13, f20, f16, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f17, 13(x12)
csrrs x13, fflags, x0
fence.i
fcvt.w.d x17, f18, rdn
csrrs x14, fflags, x0
fmax.s f15, f17, f17
csrrs x20, fflags, x0
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x15, 1(x11)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
minu x17, x14, x14
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f13, 2(x8)
csrrs x17, fflags, x0
fence.i
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x18, x13, (x9)
c.xor x14, x13
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x13, x20, x18
fcvt.s.w f16, x17, rup
csrrs x20, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x18, x16, x20
c.add x14, x14
c.xor x13, x15
li x16, 1 # SDModel boundary_value: integer boundary operand
bclr x17, x16, x20
li x9, 2415919050
flw f17, 6(x9)
csrrs x19, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x16, x17, (x9)
li x9, 2415919054
c.ld x13, 0(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919067
amomaxu.d.aqrl x15, x17, (x10)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x15, x18, x19
li x15, 0 # SDModel boundary_value: integer boundary operand
mulhsu x17, x15, x18
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x16, x14, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x11)
fence.i
fsgnj.d f16, f18, f19
csrrs x19, fflags, x0
fmsub.d f19, f20, f20, f19, dyn
csrrs x14, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x19, x20, (x12)
fcvt.lu.d x15, f16, rmm
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f20, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x18, x20
li x9, 2415919055
lh x17, 13(x9)
mulhu x18, x15, x17
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
and x17, x15, x18
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.s f14, f13, f15
csrrs x15, fflags, x0
fli.s f13, 16.0
csrrs x14, fflags, x0
li x8, 2415919052
amomaxu.d.aq x20, x14, (x8)
fmin.d f18, f13, f17
csrrs x18, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x17, rne
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmadd.s f20, f16, f18, f18, rne
csrrs x17, fflags, x0
fli.d f14, 0x1.0p-8
csrrs x13, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
srl x18, x19, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmadd.s f18, f13, f15, f13, dyn
csrrs x17, fflags, x0
fence iw, ow
c.addi16sp sp, 16
bext x19, x15, x19
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x15, x16, x13
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x19, x17, x20
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x16, x15
bclr x14, x16, x17
flt.d x18, f14, f20
csrrs x15, fflags, x0
c.nop
li x12, 2415919054
li x20, 1 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x20, x19, (x12)
orc.b x13, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f17, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 11(x10)
li x15, 0 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
sh3add.uw x19, x17, x19
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x17
csrrs x18, fflags, x0
fmadd.d f20, f14, f18, f16, rup
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x20, x14, x19
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x16, x19, (x11)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x15, x16, (x12)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
slt x17, x17, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f19, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -3204666103491863733 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -8016201880716802376 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f19, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f20, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919042
amoxor.d.aqrl x16, x16, (x12)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x20, x16, 59
ctzw x14, x19
bclri x13, x17, 11
fnmadd.d f16, f19, f16, f20, rup
csrrs x18, fflags, x0
fltq.s x19, f14, f19
csrrs x13, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
binv x16, x20, x18
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x17, x13, (x8)
srl x16, x18, x17
fence.i
mulhsu x16, x16, x15
ctz x19, x14
sh3add.uw x18, x19, x15
fmul.d f19, f19, f20, rtz
csrrs x15, fflags, x0
lui x16, 20480
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
slti x20, x17, 173
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x18, 2
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 16(x8)
c.li x13, -29
fmadd.d f19, f13, f19, f19, rdn
csrrs x16, fflags, x0
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x15, x14
fmax.s f16, f15, f17
csrrs x14, fflags, x0
li x13, 2
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrs x14, fcsr, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f13, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 12(x11)
fround.s f15, f15, dyn
csrrs x17, fflags, x0
fltq.d x16, f17, f18
csrrs x17, fflags, x0
zext.h x17, x16
fmaxm.d f15, f15, f16
csrrs x13, fflags, x0
div x19, x16, x19
fcvt.d.wu f19, x13
csrrs x17, fflags, x0
li x2, 2415919051
c.lwsp x17, 4(sp)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x18, x18, (x11)
li x12, 2415919044
amomaxu.d x17, x16, (x12)
div x14, x20, x16
li x8, 2415919055
fsd f14, 7(x8)
csrrs x20, fflags, x0
subw x20, x16, x17
fcvt.s.lu f15, x14, rdn
csrrs x20, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x14, 10
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x20, x14
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x20, x19, x20
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
slli x19, x13, 28
fcvt.s.lu f19, x15, rtz
csrrs x20, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addiw x13, 31
sub x13, x14, x16
fence.i
xori x19, x20, -738
fmv.x.w x13, f17
csrrs x13, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x16, x20, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f19, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919034
sd x17, 10(x8)
mulw x13, x18, x19
fsgnjn.d f13, f15, f19
csrrs x18, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x20, x13, (x9)
fminm.s f19, f17, f13
csrrs x18, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x17, 0(x10)
fleq.s x16, f15, f19
csrrs x19, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctzw x17, x17
fnmadd.d f16, f15, f16, f13, dyn
csrrs x18, fflags, x0
fltq.d x19, f17, f15
csrrs x15, fflags, x0
fcvt.d.s f20, f16
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f14, f13, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919058
amomaxu.w.rl x13, x14, (x9)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x13, x13, 4
binv x17, x17, x15
fround.d f15, f14, rtz
csrrs x14, fflags, x0
rem x14, x17, x13
bclri x13, x20, 45
c.ebreak
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x17, x16, 41
cpopw x15, x16
mulw x13, x17, x19
fli.d f20, 0.3125
csrrs x14, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x15, x18, x14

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