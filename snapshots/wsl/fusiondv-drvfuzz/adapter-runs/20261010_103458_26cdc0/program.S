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
li x13, 0x3dbfb4f442875ce9
li x14, 0x8c3616a577e3811a
li x15, 0x90a772d550ce5479
li x16, 0x9011e4021824c8bb
li x17, 0xb8f5cca66cbe5199
li x18, 0x951d8bc9f545bd10
li x19, 0x5c06ab9ea53887fe
li x20, 0x8fbfb5ba594429df
li x8, 0x2ead4d42eddb1e7d
fmv.d.x f13, x8
li x8, 0x4bbeea60519c7a6
fmv.d.x f14, x8
li x8, 0xfeda469bd0209eaf
fmv.d.x f15, x8
li x8, 0xe42335f4056c1e47
fmv.d.x f16, x8
li x8, 0xcd594e84696b2fd6
fmv.d.x f17, x8
li x8, 0x8ecb8634d06b1314
fmv.d.x f18, x8
li x8, 0x46d5bf6532f9b317
fmv.d.x f19, x8
li x8, 0x71dcb212bff5cb45
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x21d37f981ca93948
sd x10, 0(x9)
li x10, 0x67b09cc2a5fb5ca9
sd x10, 8(x9)
li x10, 0xebe00dca3001480f
sd x10, 16(x9)
li x10, 0x16d4d3be2d14a0d4
sd x10, 24(x9)
li x10, 0x8be02808e9a86b8c
sd x10, 32(x9)
li x10, 0x14acf8b448aae5e9
sd x10, 40(x9)
li x10, 0x8aaf00ed2cd42706
sd x10, 48(x9)
li x10, 0x762b46c042551b4
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fli.d f13, nan
csrrs x19, fflags, x0
fnmsub.s f18, f14, f14, f18, dyn
csrrs x14, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
max x13, x16, x14
li x13, 0 # SDModel boundary_value: integer boundary operand
minu x15, x13, x13
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x15, x16, x18
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x16, x19, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x15, x18, -1141
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x19, 10(x10)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x17, x15, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x14, x14, x19
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x15, x19, 29
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 12(x10)
csrrs x17, fflags, x0
li x12, 2415919072
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x16, x17, (x12)
csrrci x14, mcause, 8
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x15, x18, -582
li x15, 0 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
csrrwi x14, dscratch0, 0
li x16, 0 # SDModel boundary_value: integer boundary operand
addiw x15, x16, 275
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x15, 12(x8)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bset x15, x13, x15
fmaxm.d f14, f20, f19
csrrs x14, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x18, -25
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x15, x18
li x18, 1 # SDModel boundary_value: integer boundary operand
max x17, x18, x14
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.i
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x16, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x19, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f18, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x19, dyn
csrrs x17, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x16, x13, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f13, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f16, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f18, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x16, x15, 53
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f20, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x17, x18, (x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x20, 13(x9)
li x17, -1 # SDModel boundary_value: integer boundary operand
add.uw x14, x17, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f18, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
mul x17, x17, x13
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x15, x13, (x11)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x20, dyn
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f17, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x16, x18, 41
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x17, 14(x11)
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 3(x8)
csrrs x16, fflags, x0
fminm.d f18, f16, f19
csrrs x20, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x19, rup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f17, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
addw x19, x15, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f18, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f15, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 7(x12)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x20, x20, 1293
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
slli x20, x19, 32
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
srliw x13, x20, 24
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 8(x8)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x20, x15, (x12)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f15, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x18, x17
li x20, 1 # SDModel boundary_value: integer boundary operand
mulw x14, x20, x18
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x15, x20, (x8)
li x18, 1 # SDModel boundary_value: integer boundary operand
srli x17, x18, 36
li x14, 0 # SDModel boundary_value: integer boundary operand
ctzw x20, x14
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x16, dyn
csrrs x16, fflags, x0
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x19, 12(x9)
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 4(x12)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x18, x19
fltq.d x17, f19, f19
csrrs x13, fflags, x0
li x12, 2415919051
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x14, x17, (x12)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 0(x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f15, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x19, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f15, f16, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f18, f13, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x18, x16
li x14, 0 # SDModel boundary_value: integer boundary operand
xor x20, x14, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f14, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.aq x16, x17, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f19, f13, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x13, x14
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mul x15, x17, x13
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add x15, x20, x18
li x11, 2415919065
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x13, x13, (x11)
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x15, 4(x11)
fli.d f17, 0.375
csrrs x18, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
mulhu x17, x16, x14
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x13, 1
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x14, x16
li x14, -1 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f18, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f20, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x13, 55
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x15, 8(sp)
li x18, 1 # SDModel boundary_value: integer boundary operand
mulh x16, x18, x19
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x18, x17, x19
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x16, x20, 29
fltq.s x13, f13, f20
csrrs x13, fflags, x0
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x17, x20
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 10(x10)
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 8(x12)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x19, x20, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x20, x16, x14
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x16, x19, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f15, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f17, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 8(x12)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x16
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f13, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmin.d f15, f15, f15
csrrs x13, fflags, x0
fleq.s x13, f17, f16
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f20, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fli.d f17, 0x1.0p-15
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
bext x19, x19, x13
li x13, 1 # SDModel boundary_value: integer boundary operand
c.andi x13, 26
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x17, dyn
csrrs x18, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f19, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f20, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
fleq.d x13, f15, f17
csrrs x14, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x19, x13, x16
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x15, x15, x13
fence.tso
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x14, x17, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.s f15, f14, f20
csrrs x15, fflags, x0
li x8, 2415919054
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x16, x18, (x8)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x15, x19, 60
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x20, 14(x8)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x16, rne
csrrs x17, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x18, 0(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f13, f20, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.b x19, x20
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
add x13, x15, x19
li x14, 0 # SDModel boundary_value: integer boundary operand
xori x15, x14, -1806
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x20, x19
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 2(x11)
li x14, 1 # SDModel boundary_value: integer boundary operand
sext.h x13, x14
li x16, -1 # SDModel boundary_value: integer boundary operand
sltiu x15, x16, -872
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x16, x18, (x10)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x15, -8
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x16, x19, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f14, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x13, x18, (x12)
li x13, 1 # SDModel boundary_value: integer boundary operand
ctzw x16, x13
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x13, x15, x13
fli.s f18, 0x1.0p-3
csrrs x20, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x14, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f18, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f18, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f20, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x18, x15, x17
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x13, x14, x14
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x17, x19, 59
li x18, 0 # SDModel boundary_value: integer boundary operand
sh2add x19, x18, x14
li x18, 1 # SDModel boundary_value: integer boundary operand
or x15, x18, x15
li x12, 2415919063
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x20, x14, (x12)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x14, x14, x15
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x20, x18, (x8)
li x14, 0 # SDModel boundary_value: integer boundary operand
sll x20, x14, x13
fence r, iow
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x17, x18, (x9)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x19, dyn
csrrs x16, fflags, x0
li x8, 2415919042
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x17, x19, (x8)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x14, x17
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x20, x16, (x9)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
bext x19, x13, x20
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x16, x15, (x8)
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 4(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.rl x19, x20, (x8)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x19, x19, (x8)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x19, x19
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x14, x14
li x17, -1 # SDModel boundary_value: integer boundary operand
ctzw x15, x17
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x19, rtz
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f14, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 3(x11)
csrrs x17, fflags, x0
fence ior, io
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x13, x16, x15
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x13, x13, x17
li x16, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x17, x16, x18
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x13, -20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x14, x15, 8
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x20, x14
li x12, 2415919055
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x18, x16, (x12)
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x18, x18
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x16, x13, x19
fence.i
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x15, x20, x17
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x16, x19, 12
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x15, x18, (x9)
li x19, 1 # SDModel boundary_value: integer boundary operand
ctzw x13, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3688000644 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1136715686 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f19, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
max x18, x15, x20
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x18, x13, x18
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x14, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f14, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x15, 8(sp)
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 9(x11)
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x13, x14, 2
fence.i
li x18, 0 # SDModel boundary_value: integer boundary operand
addiw x13, x18, 757
li x15, -1 # SDModel boundary_value: integer boundary operand
mulw x19, x15, x16
li x15, 1 # SDModel boundary_value: integer boundary operand
sltiu x16, x15, -1246
c.li x19, -7
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x19, rtz
csrrs x18, fflags, x0
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 10(x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f13, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
c.mv x18, x17
li x18, -1 # SDModel boundary_value: integer boundary operand
sll x15, x18, x18
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x14, x18
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x14, x13
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addiw x14, 15
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x13, dyn
csrrs x20, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x20, x18, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f15, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 3(x9)
csrrs x18, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x13, 31
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x16, x18, 16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f14, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x14, x19
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f20, f13, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -6816399834342073892
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x14, mscratch, x19
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x15, x18, 17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f19, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f14, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
sltiu x16, x17, -1022
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x20, x20, (x12)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x15, x15
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 0(x12)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x10)
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x20, 4(x10)
c.ebreak
fmaxm.d f16, f19, f20
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
binv x14, x19, x16
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x16, x14, x13
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x16, x20, (x11)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srai x14, 63
li x13, 0 # SDModel boundary_value: integer boundary operand
and x13, x13, x13
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f16, 7(x12)
csrrs x16, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x14, 23
fnmsub.s f16, f13, f13, f16, rup
csrrs x17, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x16, x18, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f17, f18, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x13, 12(x11)
fence.i
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x15, x14, x13
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x18, x20, (x12)
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 1(x11)
csrrs x20, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x18, x17, (x11)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x19, 0 # SDModel boundary_value: integer boundary operand
bclri x17, x19, 50
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x14, x13, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f18, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f13, f14, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x16, 5(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 310356649 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f20, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x13, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f16, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x17, rup
csrrs x17, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x20, x17, x19
c.ebreak
fltq.s x19, f20, f17
csrrs x17, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
mul x14, x17, x20
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x20, 12(x9)
li x18, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x18, x15
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x14, x18, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f16, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x20, x17, x13
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x16, 12(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x19, x17, 29
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x15, dyn
csrrs x15, fflags, x0
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 7(x10)
csrrs x13, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x20, x16, x19
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x15, x13, x18
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x17, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f19, f17, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x15, x19, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f13, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x17, x13, 40
li x19, -1 # SDModel boundary_value: integer boundary operand
mul x18, x19, x15
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x18, x18
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x14, dyn
csrrs x14, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x13, x19, (x12)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f20, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 12(sp)
li x13, -1 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x13, x16
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 1(x10)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x15, x18, (x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmaxm.s f17, f18, f15
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f14, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
li x16, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x16
csrrs x17, fflags, x0
fence.i
fence.i
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 2(x9)
li x14, -1 # SDModel boundary_value: integer boundary operand
addiw x16, x14, 1489
fminm.s f19, f15, f17
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmaxm.d f17, f15, f18
csrrs x19, fflags, x0
li x16, -4966733909479103066
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x15, mtval, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x16, x20, 25
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 4(x10)
fmaxm.s f18, f17, f19
csrrs x15, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
slt x17, x16, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f16, f14, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fltq.d x13, f18, f17
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f17, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmaxm.d f19, f14, f16
csrrs x19, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 0(x10)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x20, x20, 1656
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
xor x16, x16, x15
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x15, 45
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclri x15, x15, 13
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x20, x15, x17
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x14, x20, x18
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x15
csrrs x13, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sllw x19, x18, x17
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x15, 0(x12)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x18, x15, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.d x13, f15, f14
csrrs x17, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 8(x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f13, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f16, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f14, f18, f19, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.tso
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.rl x16, x17, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f16, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919065
li x16, -1 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x16, x18, (x12)
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x20, x20
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 8(sp)
fence.i
fli.s f16, 0.625
csrrs x19, fflags, x0
fence.i
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x20, x18, 6
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f13, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x17, rmm
csrrs x13, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
slli x17, x17, 22
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f13, 6(x10)
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f17, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f14, f19, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.tso
fnmadd.s f14, f14, f17, f17, dyn
csrrs x19, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
c.mv x16, x18
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 8(x12)
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 8(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f18, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x16, x15, 25
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 16(x8)
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x16, rup
csrrs x14, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x20, rdn
csrrs x13, fflags, x0
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 6(x11)
csrrs x19, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
max x18, x20, x15
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x20
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f17, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x19, x16, x13
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 3(x11)
csrrs x15, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x17, x15, x17
fence.i
li x19, -1 # SDModel boundary_value: integer boundary operand
sltu x17, x19, x14
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x14, x19, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
srli x14, x13, 35
li x18, 1 # SDModel boundary_value: integer boundary operand
srliw x14, x18, 4
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x18, x19
c.li x20, 25
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x15, x17, 55
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f20, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f13, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919052
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x19, x19, (x11)
li x17, 1 # SDModel boundary_value: integer boundary operand
sraw x13, x17, x19
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 3(x8)
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f16, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fnmadd.d f15, f18, f18, f19, dyn
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f13, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
srai x13, x18, 28
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x15, x15, x18
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x13, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f14, f18, f17, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f13, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x16, x20, 27
li x20, 1 # SDModel boundary_value: integer boundary operand
sh3add x16, x20, x17
lui x15, 294912
li x14, 1 # SDModel boundary_value: integer boundary operand
sraw x14, x14, x15
c.ebreak
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x14, x19, (x10)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
clz x13, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f19, f20, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x14, 16(sp)
fence orw, ir
li x12, 2415919062
li x20, 1 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x20, x16, (x12)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x19, x16, 20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 586104364 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 730632279 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f14, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x15, -7
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f13, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x17, -13
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x18, x13, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f16, f14, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x19, rdn
csrrs x20, fflags, x0
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x14, 4(x12)
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 10(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x13, x14, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f13, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f18, 11(x10)
csrrs x20, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x16, x16, 52
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x19, 0 # SDModel boundary_value: integer boundary operand
andi x16, x19, -1043
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f14, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x19, -14
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
xori x15, x14, -1165
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence iow, r
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f15, 4(x11)
csrrs x14, fflags, x0
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 16(x12)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x17, x15
li x19, 0 # SDModel boundary_value: integer boundary operand
sraiw x17, x19, 25
csrrwi x20, dscratch0, 21
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x18, x20, -469
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x15, x18, 447
li x16, 0 # SDModel boundary_value: integer boundary operand
c.add x17, x16
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x16, x13, (x8)
li x13, 0 # SDModel boundary_value: integer boundary operand
sh3add x15, x13, x14
fence.i
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x17, x15
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
slt x17, x15, x18
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x15, rup
csrrs x13, fflags, x0
li x9, 2415919042
li x20, 0 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x20, x14, (x9)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x17, x20
fminm.d f18, f14, f13
csrrs x17, fflags, x0
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f19, f15, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctzw x16, x13
li x13, 0 # SDModel boundary_value: integer boundary operand
sltu x16, x13, x15
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x20, x19, 3
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x14, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 5(x11)
csrrs x15, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x16, x14
li x8, 2415919062
li x18, -1 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x18, x13, (x8)
li x13, 0 # SDModel boundary_value: integer boundary operand
ctz x20, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.d f17, f16, f20
csrrs x19, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x18, x19, 2
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f14, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f18, f15, f16, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
slti x15, x15, -1639
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f13, f19, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x20, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x18, x15, x20
li x13, -1 # SDModel boundary_value: integer boundary operand
bclri x16, x13, 8
fminm.d f18, f13, f19
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f16, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fltq.d x15, f15, f20
csrrs x14, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x15, x15, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f17, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f18, 4(x10)
csrrs x19, fflags, x0
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 1(x12)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x20, x16, -738
li x14, 1 # SDModel boundary_value: integer boundary operand
maxu x20, x14, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f15, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f19, f15, f18, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x18, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f20, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.nop
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x14, x15, (x8)
li x15, 1 # SDModel boundary_value: integer boundary operand
and x19, x15, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x17, x17, (x9)
li x19, -1 # SDModel boundary_value: integer boundary operand
orc.b x20, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f18, f17, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x14, x20, 1642
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f20, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x14, 0 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x12, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 13(x12)
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x17, x13, x17
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x18, x18
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
fmin.d f17, f18, f18
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x16, x18
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x14
csrrs x20, fflags, x0
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f19, 2(x8)
csrrs x16, fflags, x0
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x17, x14, x17
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x19, x15, x16
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x15, x16, 20
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x13, -5
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x15, 57
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x19, x20, 29
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f19, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x19, 0 # SDModel boundary_value: integer boundary operand
addw x20, x19, x18
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x17, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f16, f19, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 12(x8)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f13, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f14, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x14, 25
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
and x16, x14, x15
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x15, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f20, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x17, x16, x15
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x15, rne
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -5340258883017662539 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9013070361116061095 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f15, f20, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
mulw x17, x13, x16
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x20, x13
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3870719521991507149 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -1209805598929013566 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f14, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.aq x17, x13, (x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f16, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
mulh x16, x19, x18
flt.s x15, f20, f20
csrrs x15, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x15, x16, x13
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x18, x15, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f20, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 9(x12)
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
sraw x15, x14, x13
fmin.s f16, f19, f19
csrrs x17, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
zext.h x15, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x13, x13, 28
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srl x18, x20, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f17, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f14, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
sraw x14, x20, x19
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x18, x14, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f18, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f14, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.s f13, 3.0
csrrs x18, fflags, x0
lui x14, 536576
fli.d f15, nan
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x13, x13, x19
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x13, x13, 2045
fence.tso
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.b x14, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f16, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 16(x11)
csrrs x16, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x15, x15, (x11)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binv x15, x18, x15
li x13, -1 # SDModel boundary_value: integer boundary operand
bseti x17, x13, 34
fleq.d x19, f16, f16
csrrs x13, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
slli x17, x13, 4
fmaxm.s f18, f13, f14
csrrs x18, fflags, x0
li x12, 2415919038
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x17, x18, (x12)
c.ebreak
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x20, x18, (x11)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x20, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 3536614297 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f18, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x16, x17, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
xori x16, x15, 348
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x15, x19, x20
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x17, rne
csrrs x15, fflags, x0
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x17, x13
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x13, 35
li x17, 7337187782387585785
li x17, 0 # SDModel boundary_value: integer boundary operand
csrrw x15, instret, x17
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x19, x19, x16
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 0(sp)
li x13, -1 # SDModel boundary_value: integer boundary operand
c.slli x13, 32
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.rl x15, x17, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f13, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x15, x13, 20
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w x17, x17, (x10)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 0(x8)
fminm.d f13, f13, f20
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f15, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x19, x19, (x9)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x13, x13, 44
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x13, x13
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x18, x20
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 3(x11)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x14, rup
csrrs x13, fflags, x0
li x10, 2415919051
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x13, x19, (x10)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x18, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
srai x13, x13, 24
fmsub.s f14, f13, f13, f20, rne
csrrs x13, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x14, x17, -1305
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x16, x14, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f18, f13, f14, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clzw x14, x17
li x16, 0 # SDModel boundary_value: integer boundary operand
sub x19, x16, x17
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x16, -15
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x20, x14, x13
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x18
csrrs x17, fflags, x0
c.lui x19, 0x5
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f17, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 14(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0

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