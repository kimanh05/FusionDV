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
li x13, 0xfd6aa1121a279f55
li x14, 0xd31717d0654151b0
li x15, 0xf72fc9b5e9425c07
li x16, 0xc7d8dea1ecb25132
li x17, 0x6108d068871db6dd
li x18, 0x9a1cf534277d4b5b
li x19, 0xd8af3125f86f980b
li x20, 0x987393a47b71e3c4
li x8, 0x9d11e7cb1a166b63
fmv.d.x f13, x8
li x8, 0x5c2850987fe1d1d6
fmv.d.x f14, x8
li x8, 0x2b0c72051dec4070
fmv.d.x f15, x8
li x8, 0xa4aa2fc810dca099
fmv.d.x f16, x8
li x8, 0xcd5558c1f654c548
fmv.d.x f17, x8
li x8, 0x84d22c3e215ea0f5
fmv.d.x f18, x8
li x8, 0x15095b51303af696
fmv.d.x f19, x8
li x8, 0x2683ab7826e5c3ed
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x72fc16fc94c7487
sd x10, 0(x9)
li x10, 0x5b8d5b2a59e705fa
sd x10, 8(x9)
li x10, 0x7432832ac7adfbf9
sd x10, 16(x9)
li x10, 0xcedf27f747ca1b97
sd x10, 24(x9)
li x10, 0xc5a77ff219771df3
sd x10, 32(x9)
li x10, 0x234b5a391fc7c9c0
sd x10, 40(x9)
li x10, 0xcb860159f955b161
sd x10, 48(x9)
li x10, 0x2c544424579ad9b
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x16, x13, x14
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 16(sp)
fli.d f16, 0.3125
csrrs x17, fflags, x0
remu x16, x18, x20
fcvt.lu.s x13, f15, rtz
csrrs x16, fflags, x0
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
xor x14, x15, x19
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 0(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x13, 12(sp)
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f17, 13(x9)
csrrs x16, fflags, x0
li x9, 2415919056
lwu x18, 1(x9)
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x15, dyn
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x19, x13, (x12)
fcvt.s.d f14, f14, rdn
csrrs x16, fflags, x0
fmadd.d f14, f20, f20, f20, rdn
csrrs x13, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
minu x17, x18, x19
fmsub.d f19, f19, f14, f14, dyn
csrrs x14, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x14, x15
bclri x19, x16, 15
fence.i
li x2, 2415919037
c.ldsp x14, 16(sp)
li x9, 2415919060
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x19, x17, (x9)
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x14
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srli x16, x13, 7
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x17, x13, (x8)
fsgnjx.d f16, f18, f18
csrrs x19, fflags, x0
fnmadd.d f16, f20, f17, f13, rmm
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x16, x14, x20
fminm.d f17, f18, f18
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f14, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f20, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.slli x17, 6
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x18, 0(x12)
li x12, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 13(x12)
csrrs x14, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x20, rup
csrrs x16, fflags, x0
c.li x19, -13
fnmsub.s f14, f13, f18, f17, dyn
csrrs x19, fflags, x0
li x10, 2415919063
sh x15, 9(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f15, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 6(x12)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x13, x13
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d x17, x16, (x12)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x13, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x13, x19
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x20, x20, (x10)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f18, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
froundnx.d f16, f19, rmm
csrrs x20, fflags, x0
feq.s x15, f19, f13
csrrs x18, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 0(x8)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x18, x17, x20
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
max x17, x14, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f19, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x13, x16
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x16, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 16(x9)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x14, x20
add.uw x13, x18, x15
li x9, 2415919061
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x15, x20, (x9)
fence.i
li x10, 2415919038
ld x14, 7(x10)
fsub.s f19, f16, f19, rup
csrrs x13, fflags, x0
fence.i
rem x16, x19, x17
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.rl x20, x19, (x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -4539107806668994491 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -1927052670764988061 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f18, f16, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f19, 14(x12)
csrrs x16, fflags, x0
fence i, ir
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 16(x11)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x16, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 9(x8)
min x18, x19, x19
li x14, -1 # SDModel boundary_value: integer boundary operand
add x17, x14, x17
fmaxm.s f15, f20, f17
csrrs x19, fflags, x0
li x12, 2415919066
lwu x17, 3(x12)
c.mv x13, x18
fadd.s f15, f19, f19, dyn
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f20, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
add.uw x20, x20, x15
csrrwi x14, time, 2
li x12, 2415919060
amoor.w x17, x18, (x12)
maxu x20, x18, x13
slli.uw x16, x13, 28
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sll x15, x19, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f20, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x20, x15, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f18, f13, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 11(x8)
li x19, -1 # SDModel boundary_value: integer boundary operand
srl x17, x19, x14
fcvt.lu.d x18, f13, rne
csrrs x13, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x19, x17, 29
fdiv.s f15, f15, f15, rdn
csrrs x18, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x17, x17, x16
li x12, 2415919052
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x17, x13, (x12)
c.add x16, x14
xor x16, x20, x18
li x15, 0 # SDModel boundary_value: integer boundary operand
addi x16, x15, 1692
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fli.d f14, 32768.0
csrrs x20, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x15, 12
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f18, f15, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x19, x18
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 16(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f15, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w x14, x19, (x12)
fcvt.w.s x13, f17, rtz
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f16, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f14, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.s.w f15, x13, rne
csrrs x14, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x10)
subw x20, x14, x13
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x15, 13
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 0(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f16, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fclass.s x13, f16
csrrs x20, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x20, x16
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 10(x11)
csrrs x17, fflags, x0
fence.i
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d x14, x20, (x10)
slti x20, x20, -749
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f15, f20, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x16, x15, (x9)
fclass.d x14, f14
csrrs x14, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x18, x18, -68
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f17, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x20, x17, 779
li x19, -1 # SDModel boundary_value: integer boundary operand
sllw x14, x19, x13
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x14, x20, x14
fnmadd.s f13, f13, f14, f17, rdn
csrrs x18, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
slt x14, x17, x14
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x15, x14, 24
fmsub.d f15, f13, f20, f20, rtz
csrrs x18, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x18, rup
csrrs x18, fflags, x0
fleq.d x20, f20, f15
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 829181014 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2338271431 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f16, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.aq x16, x20, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x13, x18
maxu x16, x15, x16
li x13, 1 # SDModel boundary_value: integer boundary operand
bseti x13, x13, 25
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f20, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f15, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
ctzw x14, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.xor x14, x14
li x8, 2415919069
ld x20, 11(x8)
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x20, x13, 4
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f18, f20, f19, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
min x13, x15, x14
fminm.d f18, f18, f13
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f13, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
addiw x14, x20, 1613
fcvt.lu.d x18, f19, rup
csrrs x20, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x17, x19
fsub.s f20, f16, f17, rmm
csrrs x19, fflags, x0
c.and x15, x15
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x15, x19, x15
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x19, 6(x12)
li x11, 2415919053
li x13, 0 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x13, x14, (x11)
fmul.s f20, f18, f15, dyn
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.aq x18, x14, (x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f20, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f16, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srai x14, 10
li x18, 0 # SDModel boundary_value: integer boundary operand
mulh x18, x18, x20
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x15, rne
csrrs x13, fflags, x0
mul x18, x18, x19
fnmadd.s f13, f16, f15, f17, rup
csrrs x13, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x17, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f16, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x14, x13, -1327
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
or x14, x18, x15
li x18, -1 # SDModel boundary_value: integer boundary operand
slli x19, x18, 47
li x19, 0 # SDModel boundary_value: integer boundary operand
minu x13, x19, x20
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x15, x19, (x12)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x17, 42
flt.d x14, f14, f16
csrrs x16, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f15, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 12(x8)
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x17, rdn
csrrs x20, fflags, x0
csrrsi x17, instret, 0
li x16, 0 # SDModel boundary_value: integer boundary operand
ori x19, x16, 489
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
c.add x14, x18
froundnx.s f20, f16, rtz
csrrs x20, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
addi x18, x20, 80
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f17, f13, f17, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919062
amomax.d.rl x17, x13, (x10)
li x13, 1 # SDModel boundary_value: integer boundary operand
sltiu x20, x13, 1142
fadd.s f16, f14, f20, dyn
csrrs x17, fflags, x0
remw x15, x17, x16
fcvt.d.wu f14, x14
csrrs x17, fflags, x0
remu x16, x13, x16
fltq.s x13, f16, f20
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f20, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnj.s f14, f19, f18
csrrs x17, fflags, x0
fnmsub.s f13, f16, f20, f15, rmm
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fltq.s x15, f18, f17
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srai x14, 54
li x9, 2415919070
amomax.d.aq x16, x13, (x9)
fmaxm.s f16, f20, f14
csrrs x20, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
addi x20, x13, -933
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f19, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x17, x19, x14
fltq.d x15, f15, f13
csrrs x18, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 16(sp)
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 12(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f13, f20, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f14, f20, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f15, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f15, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -849149434507248539 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -2354659752023768577 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f13, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x14, x16, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f15, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x15, x20, -962
c.ebreak
mulhu x13, x19, x17
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x20, x17, x17
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 5(x9)
csrrs x15, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x17, x17, x16
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x15, x20
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x19, x17
li x9, 2415919065
amomax.d.rl x16, x19, (x9)
li x10, 2415919051
li x15, -1 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x15, x18, (x10)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x14, 47
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x15, x17, x16
remu x20, x20, x20
fnmadd.d f20, f14, f14, f20, dyn
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f14, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.s x14, f15, f14
csrrs x17, fflags, x0
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x20, 15(x8)
li x13, -1 # SDModel boundary_value: integer boundary operand
xor x19, x13, x15
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 1(x11)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x19, x19, 55
li x11, 2415919069
fsd f18, 10(x11)
csrrs x17, fflags, x0
fnmadd.d f15, f16, f20, f17, rtz
csrrs x14, fflags, x0
c.addi x19, -9
c.srai x13, 56
csrrci x18, mscratch, 1
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x16, x18, x15
fmv.w.x f18, x16
csrrs x17, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x20, x19, 54
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x18, dyn
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrci x17, dcsr, 0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x15, 28
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f13, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.s x18, f19, f20
csrrs x16, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x15, x18
li x14, -1 # SDModel boundary_value: integer boundary operand
c.andi x14, 2
fmadd.s f14, f19, f17, f17, rmm
csrrs x19, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
xori x20, x17, 519
li x2, 2415919052
c.ldsp x15, 0(sp)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x13, x15, 23
li x13, -1 # SDModel boundary_value: integer boundary operand
c.mv x19, x13
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 10(x9)
srli x18, x17, 50
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x20, 12(sp)
li x12, 2415919049
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x15, x16, (x12)
c.ebreak
ori x18, x17, 1307
fli.d f17, 32768.0
csrrs x20, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x18, x19, x14
li x14, 0 # SDModel boundary_value: integer boundary operand
sra x13, x14, x14
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fminm.d f19, f16, f15
csrrs x17, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f20, f19, f17, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x16, x17, 1
fsgnj.d f17, f15, f15
csrrs x19, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x16, x18, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f14, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x13, x13
li x15, -1 # SDModel boundary_value: integer boundary operand
c.or x15, x15
fleq.s x19, f16, f19
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x15, x13, -900
li x19, -1 # SDModel boundary_value: integer boundary operand
zext.h x13, x19
c.li x20, 18
addw x19, x15, x17
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x17, x18, x18
zext.h x15, x20
clz x18, x17
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sext.h x20, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f19, f14, f18, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f14, f15, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.rl x15, x16, (x8)
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 15(x8)
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f20, 13(x10)
csrrs x15, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
bclr x13, x20, x14
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x15, x14, (x11)
lui x20, 172032
fmin.d f14, f20, f16
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f18, f13, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f16, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fnmadd.d f14, f20, f16, f19, rmm
csrrs x18, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x14, x19, 9
li x14, -1 # SDModel boundary_value: integer boundary operand
slti x13, x14, 1082
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x14, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f20, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
mulhsu x20, x20, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f13, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.tso
li x16, -1 # SDModel boundary_value: integer boundary operand
and x14, x16, x15
csrrwi x19, fcsr, 7
fence.i
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 5(x12)
li x12, 2415919045
sh x17, 12(x12)
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 7(x11)
srliw x15, x19, 22
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
fmadd.d f15, f15, f16, f16, dyn
csrrs x16, fflags, x0
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x17, x17
minu x18, x19, x20
fcvt.s.d f18, f15, rtz
csrrs x15, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x15, x20, x17
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x14, 1
li x12, 2415919049
sb x15, 15(x12)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x13, 2
li x13, -1 # SDModel boundary_value: integer boundary operand
mulh x13, x13, x17
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addiw x13, -26
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x19, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f14, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x15, x13, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f15, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 0(x12)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f14, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
addw x20, x18, x20
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x17, x18, (x10)
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x18, 12(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f17, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x15, x18, 13
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 8(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f15, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 6(x9)
fence.i
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 0(x10)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x18, x18, x14
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x14, rne
csrrs x13, fflags, x0
sh2add x17, x15, x14
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x17, 9(x8)
li x9, 2415919064
amomax.d.aqrl x18, x16, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f14, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
minu x15, x19, x13
sext.h x20, x17
li x13, -1 # SDModel boundary_value: integer boundary operand
bclri x15, x13, 55
fsgnjx.d f20, f18, f19
csrrs x15, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
srai x19, x17, 50
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
bclr x16, x18, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f20, f13, f14, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x15, rmm
csrrs x18, fflags, x0
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 6(x12)
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f13, 10(x12)
csrrs x14, fflags, x0
li x9, 2415919039
amoand.w.aqrl x14, x17, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x15, 51
li x17, -1 # SDModel boundary_value: integer boundary operand
bclr x13, x17, x14
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 11(x10)
li x19, 1 # SDModel boundary_value: integer boundary operand
ori x19, x19, -1467
fcvt.l.d x20, f19, dyn
csrrs x18, fflags, x0
srli x20, x20, 51
fcvt.lu.d x20, f15, rne
csrrs x20, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
addw x14, x15, x17
c.xor x14, x15
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x19, x17, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x17
csrrs x15, fflags, x0
fmv.x.w x18, f15
csrrs x17, fflags, x0
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 1(x12)
sllw x18, x19, x14
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x16, x19
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f17, f15, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f20, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x16, x20
fsgnjx.s f16, f13, f13
csrrs x15, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
cpopw x19, x18
fnmsub.d f18, f18, f20, f20, rup
csrrs x20, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add x18, x15, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f14, f18, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f14, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919037
li x18, 0 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x18, x20, (x9)
fence.i
feq.s x16, f14, f14
csrrs x17, fflags, x0
fence.tso
fence.tso
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x17, x16, 722
li x10, 2415919070
amoor.d.rl x18, x19, (x10)
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x15, rup
csrrs x13, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x13, x18, (x12)
xori x18, x19, -1666
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x20, x14, x16
cpopw x14, x19
c.addi x14, 21
fcvt.lu.s x18, f13, rmm
csrrs x14, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
bexti x20, x15, 28
fsgnjx.s f16, f15, f15
csrrs x18, fflags, x0
fence.i
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x13, x16, 20
li x9, 2415919057
sw x18, 7(x9)
c.nop
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f18, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919039
amomax.d x18, x18, (x8)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x15, x18, 932
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.rl x16, x20, (x9)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x16, x16
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x14, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x20, x19, (x9)
fmsub.d f14, f17, f17, f17, rne
csrrs x20, fflags, x0
fleq.s x20, f19, f14
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sub x18, x14, x16
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bset x15, x17, x13
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 12(x12)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
orc.b x19, x17
c.nop
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x19
csrrs x15, fflags, x0
fcvt.lu.d x17, f14, rmm
csrrs x13, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 8(x9)
li x8, 2415919056
li x16, -1 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x16, x13, (x8)
fltq.d x16, f19, f15
csrrs x13, fflags, x0
srlw x14, x20, x19
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x16, x15, x17
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bset x20, x19, x17
li x17, 1 # SDModel boundary_value: integer boundary operand
or x18, x17, x13
li x8, 2415919042
amomax.d.aqrl x20, x14, (x8)
li x8, 2415919067
lb x16, 2(x8)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x15, x16
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x15, 8(sp)
fdiv.s f18, f15, f19, dyn
csrrs x13, fflags, x0
fcvt.lu.d x15, f18, dyn
csrrs x18, fflags, x0
fence o, i
fle.d x14, f19, f19
csrrs x18, fflags, x0
flt.s x14, f15, f15
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f17, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f17, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
clzw x15, x20
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x20, x13, x16
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x18, x14, x13
fence.i
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f13, f17, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.d f17, f20, f16
csrrs x14, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.rl x15, x20, (x9)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x13, x13, x14
c.ebreak
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
subw x20, x13, x19
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x20, rmm
csrrs x13, fflags, x0
fsub.s f20, f15, f16, rne
csrrs x20, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x17, rne
csrrs x13, fflags, x0
li x11, 2415919045
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x16, x19, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f19, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
cpop x14, x16
divw x20, x14, x14
fence iow, ow
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x14, x15, (x12)
srl x18, x20, x19
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x15, x18, (x12)
fence orw, iw
fnmsub.d f17, f15, f16, f18, dyn
csrrs x14, fflags, x0
fence.tso
fmsub.d f19, f20, f17, f16, dyn
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f17, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x13, x16, x13
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x19, 16(x11)
sext.b x19, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f14, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.li x19, 28
c.lui x15, 0x1a
li x2, 2415919067
c.sdsp x14, 0(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f20, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.aq x20, x19, (x11)
fence.i
li x13, 0 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
sext.b x17, x13
li x9, 2415919046
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x16, x14, (x9)
c.or x14, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnjn.d f20, f17, f19
csrrs x18, fflags, x0
lui x19, 512000
fence.i
c.lui x14, 0xfffe2
li x17, -1 # SDModel boundary_value: integer boundary operand
slli.uw x14, x17, 35
fleq.d x14, f19, f17
csrrs x17, fflags, x0
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f14, f15, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
or x13, x14, x14
fcvt.d.wu f16, x18
csrrs x15, fflags, x0
li x8, 2415919051
li x13, 0 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x13, x13, (x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f16, f17, f14, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.w.s x19, f19, rne
csrrs x13, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
bclri x16, x20, 37
li x13, -1 # SDModel boundary_value: integer boundary operand
ctz x19, x13
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x19, x14
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.rl x13, x13, (x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f17, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x16, x18, 23
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x17, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f15, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f19, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919032
lhu x19, 5(x12)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
slti x18, x17, 1430
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x18, x19, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919054
li x13, -1 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x13, x13, (x12)
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x14, x16
fcvt.wu.s x15, f18, dyn
csrrs x20, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x18, x18, (x11)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x20, x16, x19
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
xor x16, x14, x17
fminm.s f15, f19, f15
csrrs x19, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x20, x16, x17
fadd.s f17, f15, f15, rdn
csrrs x16, fflags, x0
fsgnjx.d f18, f17, f15
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f14, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x15, x15
fmv.d.x f19, x20
csrrs x20, fflags, x0
fence.tso
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f17, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x10)
li x14, 0 # SDModel boundary_value: integer boundary operand
bclri x14, x14, 60
froundnx.d f19, f19, rdn
csrrs x16, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x17, rmm
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
sltiu x13, x18, -849
c.nop
orc.b x20, x20
c.li x16, 1
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x13, x20, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f13, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x14, x20, x16
c.subw x15, x14
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f16, f13, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
bexti x19, x14, 2
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.lui x17, 0xb
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x16, 1(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f13, f17, f19, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f16, f19, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
clz x15, x19
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x13, x15
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x19, x20, (x12)
div x18, x17, x14
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 3(x10)
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x13, 57
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x14, x18, x16
li x12, 2415919052
flw f20, 7(x12)
csrrs x17, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x17, x13, 7
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x13, x13, x18
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x16, 2(x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f16, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x18, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f16, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x15, x14, x14
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 5(x12)
csrrs x16, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
bset x20, x14, x20
li x18, -1 # SDModel boundary_value: integer boundary operand
srli x20, x18, 33
li x8, 2415919040
sh x13, 6(x8)
li x19, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x19, x19
mulh x13, x16, x16
li x12, 2415919070
lw x13, 7(x12)
fli.s f16, 8.0
csrrs x15, fflags, x0
li x17, 1141029084
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x15, dcsr, x17
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x20, x18, (x8)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
ori x15, x13, -1416
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.rl x20, x17, (x10)
feq.s x13, f19, f17
csrrs x20, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x18, x15, 12
li x10, 2415919044
amoadd.w x18, x13, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f20, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x20, rmm
csrrs x17, fflags, x0
addi x17, x13, 1266
li x11, 2415919043
li x13, 0 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x13, x20, (x11)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x19, x14, x19
li x18, 0 # SDModel boundary_value: integer boundary operand
ori x13, x18, 693
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x20, rup
csrrs x19, fflags, x0
lui x16, 282624
sh1add x17, x16, x19
fmul.s f14, f20, f18, dyn
csrrs x18, fflags, x0
rem x17, x15, x13
feq.d x19, f18, f18
csrrs x20, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x18, x14, 1906
li x18, 0 # SDModel boundary_value: integer boundary operand
c.addi x18, 17
divu x19, x14, x15
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x17, dyn
csrrs x15, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binv x18, x20, x19
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x17, x16
li x14, 1 # SDModel boundary_value: integer boundary operand
clz x19, x14
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x18, 1 # SDModel boundary_value: integer boundary operand
sltiu x14, x18, -668
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x16, x16, x20
li x12, 2415919042
lhu x13, 1(x12)
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
bext x17, x18, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f16, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f14, 16(x11)
csrrs x18, fflags, x0
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 7(x11)
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x19, x19
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 12(x10)
fcvt.l.d x19, f20, rdn
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x19, x17, (x12)
li x13, 1 # SDModel boundary_value: integer boundary operand
srl x19, x13, x19
li x15, -1 # SDModel boundary_value: integer boundary operand
sub x15, x15, x16
froundnx.s f18, f20, rdn
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x13, rdn
csrrs x19, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x16, x17, 10
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
minu x18, x19, x18
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x15
csrrs x16, fflags, x0
fcvt.s.lu f16, x19, dyn
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f16, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
sh1add.uw x13, x13, x14
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x20, x13, 2032
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x14, x13, 50
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 9(x12)
li x10, 2415919038
amoswap.w.aq x14, x18, (x10)
bext x18, x17, x18
fmin.d f13, f17, f19
csrrs x13, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
cpopw x14, x18
li x2, 2415919053
c.sdsp x19, 16(sp)
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f19, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x14, 28
slt x14, x13, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0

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