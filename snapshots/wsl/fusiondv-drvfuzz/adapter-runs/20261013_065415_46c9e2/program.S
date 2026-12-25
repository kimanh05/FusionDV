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
li x13, 0x6b013659b63762bb
li x14, 0xabcfbf7ea9806524
li x15, 0x25338eeb5d88010c
li x16, 0x6c64dfe1ab1d89eb
li x17, 0x93e5343e7849a0c1
li x18, 0x588c7e46be090b03
li x19, 0x6d0f15addaf8b176
li x20, 0x39aaa0bf895cb669
li x8, 0xda79249726e08c1c
fmv.d.x f13, x8
li x8, 0x45b7e9e8ee9a9bb1
fmv.d.x f14, x8
li x8, 0xfaf470aa8d3ae43
fmv.d.x f15, x8
li x8, 0xa83a0926c9190df3
fmv.d.x f16, x8
li x8, 0xc169ea0a5ddf3551
fmv.d.x f17, x8
li x8, 0xb56af926741d3329
fmv.d.x f18, x8
li x8, 0xc835049112123bd4
fmv.d.x f19, x8
li x8, 0x3689063b7ea947d3
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb8f7733f54e009fc
sd x10, 0(x9)
li x10, 0xad7df4d31ee720fb
sd x10, 8(x9)
li x10, 0x7615b2a613510f2e
sd x10, 16(x9)
li x10, 0xab775a41df455da5
sd x10, 24(x9)
li x10, 0x9f818d41f6ba2c33
sd x10, 32(x9)
li x10, 0x754493d328e2baa0
sd x10, 40(x9)
li x10, 0xec34801d771f0382
sd x10, 48(x9)
li x10, 0xeed117f2ffd2aafe
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x10, 2415919035
sw x15, 14(x10)
min x15, x20, x16
clz x20, x14
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x2, 2415919068
c.ldsp x13, 0(sp)
fle.s x19, f20, f16
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f18, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmin.s f20, f17, f19
csrrs x15, fflags, x0
li x10, 2415919055
amoxor.d.aqrl x18, x19, (x10)
li x10, 2415919057
lbu x18, 7(x10)
fminm.s f20, f16, f15
csrrs x14, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x11)
maxu x18, x20, x14
fsgnjx.s f16, f13, f14
csrrs x14, fflags, x0
fcvt.s.w f17, x19, rmm
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -8962536993359367509 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 5695748892430842355 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f19, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.d.s f17, f18
csrrs x20, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x13, x18, x20
li x8, 2415919064
amomaxu.w.aqrl x18, x18, (x8)
fcvtmod.w.d x19, f13, rtz
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f20, f15, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
max x19, x14, x15
li x2, 2415919057
c.sdsp x16, 16(sp)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x20, x17, x13
sraiw x17, x18, 13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f14, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.tso
div x14, x18, x20
mulh x13, x20, x20
div x19, x13, x18
clzw x13, x19
sh1add.uw x19, x16, x20
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x18, 15(x9)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.aq x17, x16, (x9)
li x16, 0 # SDModel boundary_value: integer boundary operand
add x13, x16, x17
feq.s x17, f20, f18
csrrs x20, fflags, x0
sltiu x13, x13, 1151
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x20, x15
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x20, x18, (x12)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x17, x16, x20
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x19, rdn
csrrs x15, fflags, x0
fclass.d x14, f17
csrrs x20, fflags, x0
li x2, 2415919045
c.swsp x16, 0(sp)
c.or x15, x15
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x16, 16(sp)
li x8, 2415919063
amoor.w.aq x16, x19, (x8)
li x16, -1 # SDModel boundary_value: integer boundary operand
srai x16, x16, 19
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 8(x10)
fence ir, iw
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f16, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
maxu x14, x17, x15
fclass.d x14, f16
csrrs x18, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x18, x17, x13
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x16, x20
froundnx.s f13, f13, rup
csrrs x14, fflags, x0
li x11, 2415919038
sd x18, 7(x11)
xor x18, x14, x16
fclass.d x17, f17
csrrs x19, fflags, x0
sltu x13, x15, x13
add x18, x20, x15
fround.d f15, f18, dyn
csrrs x18, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f20, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x20, x15, x16
bclri x15, x16, 25
bset x14, x16, x14
fcvt.l.d x18, f14, dyn
csrrs x18, fflags, x0
xor x15, x20, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fround.d f14, f16, rup
csrrs x15, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x16, x19
fnmadd.d f13, f20, f17, f20, rne
csrrs x14, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x17, x20, 187
li x10, 2415919063
amomin.d.aq x13, x17, (x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f15, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f14, f13, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fadd.s f17, f15, f18, dyn
csrrs x17, fflags, x0
froundnx.d f13, f18, dyn
csrrs x20, fflags, x0
sext.h x16, x13
bclri x17, x18, 62
fmv.x.w x15, f13
csrrs x20, fflags, x0
fmin.d f20, f20, f20
csrrs x19, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f16, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
max x14, x16, x16
addw x14, x18, x15
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x16, x16
li x12, 2415919045
ld x18, 10(x12)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 8(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x18, x18, 50
fmin.s f13, f18, f19
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f13, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f17, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmsub.d f16, f17, f19, f19, rne
csrrs x13, fflags, x0
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 5(x9)
fmv.x.w x16, f16
csrrs x17, fflags, x0
fcvt.d.wu f15, x19
csrrs x18, fflags, x0
c.nop
fcvt.s.l f14, x20, dyn
csrrs x13, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x18, rne
csrrs x20, fflags, x0
fence.i
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 12(x8)
mul x19, x16, x17
srliw x15, x17, 12
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f16, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence r, iorw
froundnx.s f15, f13, rmm
csrrs x16, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x18, x13, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f20, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f14, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
srli x18, x19, 29
fltq.s x20, f14, f20
csrrs x20, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x14, x17, x15
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x20, x18
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x18, x20, x17
li x9, 2415919044
fld f16, 7(x9)
csrrs x19, fflags, x0
c.ebreak
li x10, 2415919055
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x15, x17, (x10)
froundnx.s f13, f16, rne
csrrs x18, fflags, x0
fltq.s x19, f13, f13
csrrs x19, fflags, x0
fence.i
fsub.s f17, f16, f13, dyn
csrrs x15, fflags, x0
fence.i
c.mv x14, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x20, x17, x14
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x15, x20, (x12)
fmul.s f17, f13, f15, rtz
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 0(x9)
fltq.s x16, f14, f17
csrrs x18, fflags, x0
sh2add.uw x16, x14, x20
fmul.s f14, f16, f17, rne
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f17, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x16, rmm
csrrs x19, fflags, x0
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x20, 7(x9)
fence.tso
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x20, rtz
csrrs x19, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x16, x20, 3
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f19, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.aq x13, x13, (x10)
li x10, 2415919046
amomax.w.rl x20, x14, (x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3288252392 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2915082034 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f13, f15, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.slli x18, 23
li x13, 0 # SDModel boundary_value: integer boundary operand
xor x13, x13, x20
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x18, x18, x19
li x9, 2415919032
lb x16, 7(x9)
xor x20, x15, x20
fsgnj.s f17, f18, f16
csrrs x17, fflags, x0
li x10, 2415919040
amoor.d.aq x19, x17, (x10)
li x16, 1 # SDModel boundary_value: integer boundary operand
cpop x19, x16
li x8, 2415919059
lh x14, 4(x8)
sllw x17, x14, x13
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x19, 4(x8)
fence.i
bset x17, x19, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.tso
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x13, x13, 42
c.nop
c.srli x14, 15
srliw x16, x13, 27
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
lui x17, 548864
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x19, x18, (x11)
xor x16, x18, x18
fsgnjn.d f13, f15, f13
csrrs x17, fflags, x0
li x2, 2415919068
c.ldsp x16, 16(sp)
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 5(x9)
c.srai x15, 53
li x8, 2415919055
amomax.w.aqrl x14, x19, (x8)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x17, x17, (x10)
fle.d x14, f16, f19
csrrs x16, fflags, x0
fcvt.s.wu f19, x20, dyn
csrrs x20, fflags, x0
fsqrt.d f18, f14, rtz
csrrs x15, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
bclr x14, x20, x19
c.addiw x18, 19
slti x13, x19, -968
minu x13, x20, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f20, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 13(x8)
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x14, x15, (x10)
flt.d x20, f20, f18
csrrs x14, fflags, x0
li x9, 2415919050
ld x20, 7(x9)
fnmadd.d f14, f15, f18, f18, rup
csrrs x14, fflags, x0
fround.d f14, f18, rdn
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x13, x13, 21
sraiw x20, x17, 1
ctz x16, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
sext.b x16, x20
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x19, x20
li x13, -1 # SDModel boundary_value: integer boundary operand
maxu x18, x13, x13
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.aq x18, x17, (x12)
fdiv.d f13, f19, f19, dyn
csrrs x20, fflags, x0
srl x16, x15, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f18, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
xor x17, x20, x18
li x11, 2415919048
c.sd x13, 8(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mul x17, x17, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f18, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x13, x19, (x11)
li x11, 2415919038
sw x14, 2(x11)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x17, x17, 1764
fmin.s f16, f20, f18
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x17, x14, x20
fltq.s x13, f15, f16
csrrs x19, fflags, x0
fminm.d f19, f16, f16
csrrs x17, fflags, x0
fence.i
divuw x18, x14, x18
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x18, x16
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
cpopw x17, x18
lui x17, 937984
li x10, 2415919032
sd x14, 14(x10)
srlw x18, x13, x13
xori x14, x17, -1548
fsgnjx.s f13, f19, f17
csrrs x17, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x17, x17, 19
fence.tso
fence r, o
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x17, x15, 44
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.b x14, x20
fence.i
fcvt.l.s x15, f15, rne
csrrs x17, fflags, x0
sltiu x17, x14, 1636
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x14, x18, x18
fsub.s f20, f14, f13, rup
csrrs x13, fflags, x0
slt x14, x14, x15
fcvt.lu.s x17, f16, rup
csrrs x18, fflags, x0
slli.uw x19, x13, 5
fmul.d f14, f15, f19, rup
csrrs x15, fflags, x0
li x10, 2415919055
lhu x14, 11(x10)
mulhu x18, x20, x17
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 1(x9)
fcvt.d.wu f20, x13
csrrs x15, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sra x17, x15, x15
fmul.s f13, f15, f13, dyn
csrrs x13, fflags, x0
fence.i
li x10, 2415919049
amoxor.w.aq x15, x13, (x10)
c.li x16, -9
mulhsu x15, x14, x19
c.addiw x18, -26
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x20, 3(x8)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x15, x15
srlw x19, x15, x14
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 12(x8)
remu x16, x20, x15
li x12, 2415919055
amomin.d x13, x18, (x12)
binv x18, x18, x18
c.li x16, 21
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 14(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sll x15, x17, x17
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x20, x20
li x9, 2415919032
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x17, x13, (x9)
fdiv.d f17, f16, f16, dyn
csrrs x16, fflags, x0
fcvt.d.w f18, x18
csrrs x20, fflags, x0
lui x20, 327680
li x15, 0 # SDModel boundary_value: integer boundary operand
bexti x14, x15, 56
cpopw x17, x20
li x13, 1 # SDModel boundary_value: integer boundary operand
bset x18, x13, x14
c.lui x19, 0x1d
li x18, -1 # SDModel boundary_value: integer boundary operand
ctzw x13, x18
srl x14, x17, x15
sllw x15, x18, x18
c.ebreak
li x12, 2415919040
amominu.w.aqrl x13, x17, (x12)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x15, x20, 940
li x10, 2415919069
fld f17, 16(x10)
csrrs x16, fflags, x0
fnmadd.d f15, f15, f13, f13, rmm
csrrs x18, fflags, x0
lui x14, 163840
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x19, 19
li x9, 2415919064
amomax.w.rl x15, x18, (x9)
fnmsub.d f20, f15, f16, f20, rdn
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x14, x13, x18
li x8, 2415919069
amoand.d.aqrl x19, x17, (x8)
bext x19, x18, x14
cpopw x15, x13
slliw x13, x20, 12
li x13, -1 # SDModel boundary_value: integer boundary operand
sltu x19, x13, x15
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x16, 0(sp)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x13, x13, (x9)
fclass.s x17, f18
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x17, x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f18, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x13, 17
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x16
csrrs x16, fflags, x0
maxu x19, x14, x17
remu x13, x20, x19
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x13, x13, x20
li x9, 2415919038
fsw f18, 4(x9)
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f18, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x14
csrrs x14, fflags, x0
c.addw x14, x14
mul x18, x17, x18
fcvt.d.lu f19, x15, rne
csrrs x20, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x14, x18, x13
fence ir, iw
sh1add.uw x16, x19, x18
li x8, 2415919071
amoxor.d.aqrl x13, x20, (x8)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x16, x14, x19
flt.s x17, f17, f20
csrrs x14, fflags, x0
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 2(x12)
csrrs x19, fflags, x0
c.addw x15, x14
li x8, 2415919033
amoor.w.rl x17, x18, (x8)
mulhsu x19, x17, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f15, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 12(x10)
li x2, 2415919044
c.sdsp x20, 16(sp)
mulw x16, x20, x19
fsqrt.d f20, f19, rup
csrrs x17, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x19, x19, (x12)
sllw x18, x13, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f18, f16, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
lui x18, 499712
li x18, -1 # SDModel boundary_value: integer boundary operand
srl x17, x18, x14
flt.d x18, f13, f13
csrrs x18, fflags, x0
li x16, 5925878136960672963
csrrw x20, time, x16
fence.i
mulhsu x16, x13, x18
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x18, x14, x20
fclass.d x14, f17
csrrs x17, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x13, 8
li x15, 1 # SDModel boundary_value: integer boundary operand
bext x18, x15, x15
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x19, x18, x20
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f15, f18, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.lui x16, 0xfffe5
min x15, x20, x18
li x19, 4093624124023131745
csrrw x14, mtval, x19
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x19, x14, 43
maxu x17, x17, x13
c.andi x14, 25
fence.i
or x17, x13, x20
fmax.s f18, f17, f16
csrrs x13, fflags, x0
li x10, 2415919043
ld x20, 11(x10)
fadd.d f14, f13, f13, dyn
csrrs x19, fflags, x0
fli.s f17, 0.5
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fminm.d f17, f17, f16
csrrs x14, fflags, x0
xori x16, x20, 1263
c.and x13, x15
li x12, 2415919039
amominu.d x17, x16, (x12)
fclass.d x16, f19
csrrs x16, fflags, x0
bexti x18, x16, 52
li x16, 1 # SDModel boundary_value: integer boundary operand
addw x16, x16, x16
fsqrt.s f14, f18, rmm
csrrs x17, fflags, x0
li x11, 2415919044
c.sw x13, 12(x11)
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x18, 7(x10)
orc.b x17, x15
li x10, 2415919065
flw f17, 13(x10)
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x15, x19
fcvt.s.l f20, x15, rtz
csrrs x14, fflags, x0
li x10, 2415919062
amominu.w.aqrl x20, x18, (x10)
froundnx.d f13, f16, rdn
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f19, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fli.d f15, min
csrrs x14, fflags, x0
add.uw x14, x14, x16
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 3(x9)
c.lui x14, 0xfffe4
c.or x14, x14
li x11, 2415919056
amoor.d.aq x13, x18, (x11)
fnmsub.s f13, f19, f17, f16, dyn
csrrs x17, fflags, x0
add.uw x20, x19, x15
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x15, x19, -1533
li x2, 2415919046
c.lwsp x17, 16(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f13, f18, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x20, -21
li x8, 2415919059
amomaxu.d x16, x18, (x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f17, f18, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
bset x17, x14, x20
fsgnjx.d f16, f13, f19
csrrs x20, fflags, x0
fcvt.s.w f19, x20, rup
csrrs x19, fflags, x0
fmsub.s f19, f13, f13, f20, rne
csrrs x18, fflags, x0
li x10, 2415919037
sh x15, 14(x10)
fminm.s f13, f18, f14
csrrs x17, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addiw x13, -12
c.andi x14, -28
mulhu x18, x15, x20
fcvt.s.wu f16, x18, rdn
csrrs x13, fflags, x0
fmadd.d f15, f15, f16, f13, dyn
csrrs x13, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.andi x13, 19
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x15, x20
fnmsub.d f16, f19, f19, f20, rup
csrrs x15, fflags, x0
li x10, 2415919043
amoand.d.aq x15, x20, (x10)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x20, x14, x20
csrrsi x17, mtval2, 23
flt.d x20, f16, f17
csrrs x17, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
binv x17, x13, x19
max x16, x13, x17
li x11, 2415919044
amoxor.w.aq x13, x18, (x11)
li x11, 2415919061
lw x17, 7(x11)
c.lui x14, 0xfffe4
fadd.d f16, f15, f16, rup
csrrs x18, fflags, x0
fle.d x20, f19, f13
csrrs x17, fflags, x0
li x11, 2415919045
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x19, x18, (x11)
fdiv.s f15, f13, f17, dyn
csrrs x16, fflags, x0
c.li x18, 21
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f16, f17, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919033
lh x13, 9(x8)
and x20, x16, x16
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x19, x20, 22
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x16, x13, x17
li x11, 2415919037
amoswap.d.rl x18, x13, (x11)
li x19, 1 # SDModel boundary_value: integer boundary operand
sh1add x17, x19, x14
fmv.x.d x18, f20
csrrs x14, fflags, x0
fcvt.l.d x15, f13, rmm
csrrs x17, fflags, x0
fnmsub.s f14, f20, f17, f17, rne
csrrs x20, fflags, x0
c.ebreak
sltu x18, x18, x14
li x18, 10
csrrw x20, fflags, x18
fcvt.s.l f20, x19, rdn
csrrs x16, fflags, x0
fmax.d f19, f13, f13
csrrs x17, fflags, x0
li x11, 2415919041
lb x17, 0(x11)
fround.d f14, f15, rdn
csrrs x18, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 16(x10)
fmul.s f17, f15, f19, dyn
csrrs x14, fflags, x0
fli.d f18, min
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f17, f13, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fadd.d f16, f18, f20, rtz
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x14, 9
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x15, x20, 1587
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 7(x11)
slli.uw x18, x18, 36
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f17, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
remw x18, x18, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f18, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
sltiu x18, x15, -18
fence.i
c.srai x15, 2
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x15, x13, x17
li x2, 2415919065
c.sdsp x14, 8(sp)
sh1add.uw x17, x15, x17
fnmadd.s f13, f17, f17, f17, rne
csrrs x14, fflags, x0
li x9, 2415919045
amoor.w x17, x19, (x9)
fence.i
fle.s x13, f20, f16
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f14, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x19, x13, (x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f18, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
addiw x19, x20, -1015
li x18, 7067992968749710238
csrrs x14, cycle, x18
fleq.s x14, f19, f14
csrrs x16, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x20, x18, -1328
fnmsub.s f16, f13, f18, f16, rdn
csrrs x20, fflags, x0
fleq.s x19, f16, f15
csrrs x16, fflags, x0
minu x14, x13, x15
divu x20, x16, x16
clz x14, x17
fcvt.s.wu f19, x19, rmm
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
slti x18, x13, -805
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f15, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 4(x12)
fcvt.s.w f13, x15, rmm
csrrs x13, fflags, x0
flt.s x13, f16, f20
csrrs x13, fflags, x0
li x12, 2415919050
amoadd.d.rl x13, x15, (x12)
bset x14, x13, x17
cpop x19, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f15, f14, f20, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f15, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919061
amominu.d.aq x19, x13, (x11)
li x14, -1 # SDModel boundary_value: integer boundary operand
sext.h x20, x14
li x2, 2415919060
c.ldsp x16, 8(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f17, f14, f20, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
slli.uw x16, x15, 31
fnmsub.d f17, f17, f19, f17, rup
csrrs x20, fflags, x0
c.ebreak
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f13, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrci x18, dpc, 5
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fadd.d f18, f20, f18, dyn
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srai x13, 1
li x11, 2415919054
fld f19, 16(x11)
csrrs x16, fflags, x0
c.nop
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 0(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f14, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
remuw x13, x18, x14
fli.d f15, 3.0
csrrs x18, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x18, x16, x14
fmsub.s f18, f16, f15, f15, rne
csrrs x15, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x18, x14, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f17, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919037
amoadd.d x18, x16, (x10)
fround.d f18, f20, rne
csrrs x13, fflags, x0
fnmadd.d f18, f18, f17, f19, rne
csrrs x17, fflags, x0
fence.i
fcvt.lu.s x14, f13, rne
csrrs x14, fflags, x0
xor x14, x18, x18
sh3add.uw x18, x15, x16
xori x19, x19, 1767
srli x17, x16, 41
li x13, 0 # SDModel boundary_value: integer boundary operand
addiw x14, x13, 1584
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919039
amoand.d.aqrl x16, x18, (x11)
ctzw x18, x18
fsgnj.d f14, f14, f13
csrrs x16, fflags, x0
fcvtmod.w.d x16, f15, rtz
csrrs x20, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x19, x20, 1909
li x12, 2415919068
amomin.w x20, x14, (x12)
ctzw x17, x17
fsub.s f13, f19, f18, dyn
csrrs x16, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
srliw x19, x20, 0
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x18, x15, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f19, f18, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f18, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
xori x18, x13, -749
fmaxm.d f17, f13, f13
csrrs x14, fflags, x0
fcvt.d.w f18, x20
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f19, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x14, x19, x19
fli.s f16, 1.0
csrrs x15, fflags, x0
c.addiw x18, 12
li x12, 2415919038
amoxor.w.rl x14, x14, (x12)
li x9, 2415919046
amomax.d.aq x16, x15, (x9)
c.srli x14, 61
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x19, x20, (x12)
fence.tso
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x18, x14, (x10)
fclass.s x20, f16
csrrs x16, fflags, x0
rem x15, x16, x16
fltq.d x14, f17, f17
csrrs x20, fflags, x0
fmul.d f14, f20, f14, rdn
csrrs x16, fflags, x0
li x2, 2415919066
c.ldsp x16, 8(sp)
andi x20, x13, 1822
fence or, ir
fcvt.s.l f18, x18, rup
csrrs x17, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f14, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.l.s x15, f16, dyn
csrrs x19, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x14, x13
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x15, x16
csrrci x15, mcause, 3
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x18, rmm
csrrs x14, fflags, x0
sh2add x16, x20, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x15, x17
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x20, x17, -1379
minu x17, x15, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f13, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnjx.d f17, f13, f18
csrrs x13, fflags, x0
sltu x20, x15, x17
fmaxm.d f15, f18, f15
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f13, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
zext.h x20, x18
fcvt.w.s x18, f16, rne
csrrs x19, fflags, x0
fcvt.lu.s x18, f14, rdn
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x14, x18, (x10)
c.nop
li x10, 2415919040
sh x14, 10(x10)
slti x16, x20, 1564
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x16, x16, x19
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x20, x17, 19
fsgnj.s f16, f13, f17
csrrs x18, fflags, x0
c.addiw x19, 10
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x14, x16, x17
li x8, 2415919041
c.ld x15, 8(x8)
fadd.s f16, f18, f17, dyn
csrrs x17, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f17, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x17, x13, x16
fltq.s x17, f18, f19
csrrs x15, fflags, x0
fsgnjx.s f16, f18, f19
csrrs x16, fflags, x0
li x12, 2415919043
lwu x18, 11(x12)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x15, x14, x19
fleq.d x16, f13, f17
csrrs x20, fflags, x0
fleq.d x18, f20, f16
csrrs x17, fflags, x0
c.li x14, -9
froundnx.s f17, f13, dyn
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f13, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fdiv.d f18, f16, f13, rdn
csrrs x18, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x16, x13, x19
li x19, 0 # SDModel boundary_value: integer boundary operand
sllw x15, x19, x14
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 13(x11)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x13, x20, 30
add.uw x17, x20, x19
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x19, x15, x15
fmaxm.s f16, f18, f16
csrrs x20, fflags, x0
fsgnjx.s f20, f20, f18
csrrs x16, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x15, x18, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x16, dyn
csrrs x20, fflags, x0
srlw x20, x19, x16
c.ebreak
fcvt.d.lu f18, x16, dyn
csrrs x20, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x16, x13
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x13, x17, x15
fmaxm.d f19, f19, f13
csrrs x15, fflags, x0
li x2, 2415919064
c.sdsp x13, 16(sp)
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x16, x20
fnmsub.s f18, f15, f14, f20, rup
csrrs x13, fflags, x0
li x9, 2415919036
amomaxu.d.rl x18, x15, (x9)
fcvt.s.wu f13, x13, rtz
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x14, x19, (x10)
sh1add x13, x19, x19
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x20, x15, x19
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x17
csrrs x15, fflags, x0
minu x15, x17, x14
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x19, x20
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x15, -23
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x19, x20, x20
c.nop
clzw x19, x20
c.lui x17, 0x1a
fcvt.s.l f16, x14, rne
csrrs x14, fflags, x0
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 1(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
c.sub x15, x15
c.slli x19, 6
li x8, 2415919056
lb x13, 3(x8)
srl x16, x15, x19
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x16, 16(x9)
fence.i
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x20, x15
fcvt.s.w f15, x15, rtz
csrrs x13, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x18, x17, (x10)
fmin.d f19, f19, f17
csrrs x17, fflags, x0
orc.b x17, x13
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x19, x17, 1238
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x17, 20
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x19, x18
fsqrt.d f17, f17, rne
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f13, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x14, x13
csrrci x20, mscratch, 8
li x11, 2415919062
amomaxu.w.rl x17, x14, (x11)
li x20, 1 # SDModel boundary_value: integer boundary operand
cpopw x15, x20
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x13, 6(x8)
bclr x15, x19, x18
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x20, x16, 54
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x17, rne
csrrs x18, fflags, x0
li x9, 2415919050
lb x18, 0(x9)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x14, x15, x17
fsqrt.d f16, f14, rtz
csrrs x17, fflags, x0
sltu x16, x13, x17
sh3add x14, x14, x20
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x19, x16, (x12)
fminm.d f14, f13, f13
csrrs x17, fflags, x0
fmv.w.x f17, x17
csrrs x19, fflags, x0
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x16, x13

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