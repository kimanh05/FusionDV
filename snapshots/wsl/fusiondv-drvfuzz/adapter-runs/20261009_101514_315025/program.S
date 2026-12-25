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
li x13, 0xdcef12f163136fa7
li x14, 0xba68a35ba69a46f7
li x15, 0xf95713ddcc2f9f26
li x16, 0x717c6e663ff91ab2
li x17, 0xf92b686eb509c7bf
li x18, 0x8e213fbd5b9e9459
li x19, 0xdb21bd84367ea8cf
li x20, 0x3cac7b68222ed275
li x8, 0xb4baff450d632002
fmv.d.x f13, x8
li x8, 0xd20ceebca64143f1
fmv.d.x f14, x8
li x8, 0xd9a5bcf9143379e
fmv.d.x f15, x8
li x8, 0xe6ec865c2f52e843
fmv.d.x f16, x8
li x8, 0x933cde15c1a5b571
fmv.d.x f17, x8
li x8, 0xa4057e80adefb788
fmv.d.x f18, x8
li x8, 0xe9d8b036a2480db9
fmv.d.x f19, x8
li x8, 0x10feafacb26da2bb
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd911d69f79b7f893
sd x10, 0(x9)
li x10, 0x863e6da1028d4466
sd x10, 8(x9)
li x10, 0xa6a44ed4b40678fd
sd x10, 16(x9)
li x10, 0xcaefc7857f5b2fae
sd x10, 24(x9)
li x10, 0xa4eb0a75a37299a9
sd x10, 32(x9)
li x10, 0xb8e99b220ee17a74
sd x10, 40(x9)
li x10, 0xf6b43cf211886bdc
sd x10, 48(x9)
li x10, 0x27157522c164c3aa
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
max x16, x16, x16
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x17, x19, 45
li x9, 2415919035
amoxor.d.aqrl x15, x16, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fleq.d x20, f15, f16
csrrs x17, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x14, x15, x19
fmul.d f20, f16, f14, rup
csrrs x15, fflags, x0
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f17, 14(x8)
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x14, x14
li x13, -1 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x17, 6(x8)
fli.d f19, 0.75
csrrs x17, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x20, 8(sp)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x18, x15, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f14, f18, f19, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f16, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x18, x15
li x12, 2415919050
li x14, 1 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x14, x16, (x12)
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f14, f19, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x14
csrrs x19, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x13, rne
csrrs x13, fflags, x0
li x2, 2415919051
c.ldsp x16, 16(sp)
sraiw x15, x13, 23
li x17, 1 # SDModel boundary_value: integer boundary operand
slli x19, x17, 10
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 0(sp)
add x16, x15, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f13, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
addw x16, x17, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
andi x19, x14, -814
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
fmax.s f17, f14, f15
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x18, 13(x10)
flt.s x18, f13, f16
csrrs x13, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
clz x18, x16
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x16, 12(sp)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f15, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x20, x17
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x13, x14, (x9)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x18, x20, x13
li x20, -1 # SDModel boundary_value: integer boundary operand
sllw x18, x20, x18
c.mv x16, x19
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x13, 4
fence w, iw
li x12, 2415919034
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x17, x19, (x12)
li x13, 1 # SDModel boundary_value: integer boundary operand
sh3add.uw x17, x13, x14
fmsub.d f13, f15, f13, f15, rdn
csrrs x18, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sllw x13, x16, x17
fsgnj.d f15, f15, f15
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x17, x17, 55
remw x19, x20, x15
li x14, -1 # SDModel boundary_value: integer boundary operand
sll x14, x14, x19
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x16, x19, (x9)
rem x15, x17, x15
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 11(x8)
fleq.s x18, f17, f17
csrrs x19, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x18, x19
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sll x20, x15, x19
li x10, 2415919043
li x18, 1 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x18, x18, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f13, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
sh3add.uw x20, x16, x13
fleq.s x17, f15, f17
csrrs x16, fflags, x0
fmaxm.s f20, f14, f17
csrrs x19, fflags, x0
ctzw x19, x15
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mul x14, x13, x19
fsgnjn.s f13, f19, f18
csrrs x15, fflags, x0
fli.d f19, 8.0
csrrs x20, fflags, x0
fmv.w.x f20, x14
csrrs x17, fflags, x0
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 10(x9)
li x8, 2415919034
fld f17, 7(x8)
csrrs x13, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x16, x16
fcvt.s.w f19, x19, rmm
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x14, 13(x9)
li x19, 1 # SDModel boundary_value: integer boundary operand
bset x18, x19, x15
fcvt.wu.s x13, f19, dyn
csrrs x15, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x19, x16, (x10)
fltq.s x13, f17, f20
csrrs x18, fflags, x0
fnmadd.d f19, f17, f14, f18, dyn
csrrs x13, fflags, x0
lui x17, 475136
li x12, 2415919044
amomaxu.d.aq x19, x16, (x12)
li x13, -1 # SDModel boundary_value: integer boundary operand
minu x17, x13, x19
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x15, x19
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 15(x11)
csrrs x16, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x16, x13, x14
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add x15, x13, x19
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x20, x17, (x10)
c.li x20, -3
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x14, 53
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f16, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x17, x18, x19
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 12(x12)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 0(sp)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x16, x19, 10
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 16(x9)
divuw x14, x16, x18
li x17, -1 # SDModel boundary_value: integer boundary operand
sra x19, x17, x17
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclri x13, x18, 53
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x14, x17
li x15, -1 # SDModel boundary_value: integer boundary operand
srli x16, x15, 8
li x16, -1 # SDModel boundary_value: integer boundary operand
add x18, x16, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f18, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.d.l f18, x20, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f20, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f19, f17, f13, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x20, rne
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f18, f15, f16, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x15
csrrs x18, fflags, x0
li x13, -6846191143925673321
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x15, time, x13
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x20, x13, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x13, 8(x12)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x18, x15, x17
li x18, 0 # SDModel boundary_value: integer boundary operand
subw x14, x18, x19
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
add x14, x15, x16
srai x15, x14, 36
li x10, 2415919050
li x14, -1 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x14, x18, (x10)
mulhu x16, x19, x19
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x17, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f20, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f17, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x13, x16, x20
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x13, x14, (x11)
li x8, 2415919038
amomin.w x20, x18, (x8)
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x16, x19
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x16, x20
addw x17, x14, x17
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x18, x20, -38
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f18, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.d f19, f15, dyn
csrrs x19, fflags, x0
fmaxm.d f20, f19, f20
csrrs x20, fflags, x0
mulw x17, x20, x15
fence.i
li x2, 2415919057
c.ldsp x18, 16(sp)
li x10, 2415919034
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x20, x15, (x10)
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 8(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f18, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f20, f18, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fminm.d f18, f18, f17
csrrs x18, fflags, x0
mulh x20, x15, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f15, f19, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.s f17, f16, f14
csrrs x19, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
slli x16, x20, 49
li x9, 2415919064
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x13, x16, (x9)
li x9, 2415919038
amoand.w.aq x20, x20, (x9)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x17, x17, 60
fcvt.w.d x13, f17, rup
csrrs x16, fflags, x0
c.ebreak
fmaxm.s f16, f15, f15
csrrs x18, fflags, x0
mulw x14, x14, x17
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x19, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f16, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnjx.s f14, f15, f15
csrrs x16, fflags, x0
fmul.s f20, f18, f18, dyn
csrrs x14, fflags, x0
fclass.d x14, f17
csrrs x18, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
sraw x14, x18, x14
fleq.s x18, f19, f13
csrrs x20, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x13, x18, x14
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x20, x20, x16
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x20, x18, (x10)
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x14, rtz
csrrs x13, fflags, x0
c.ebreak
fleq.s x18, f17, f15
csrrs x14, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x18, x18, x15
fence.tso
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x15, x19, x17
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x18, x15, (x9)
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 5(x10)
li x18, 0 # SDModel boundary_value: integer boundary operand
add.uw x14, x18, x15
li x10, 2415919068
amominu.d.aqrl x17, x15, (x10)
fence.tso
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x13, x13, 428
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 10(x9)
li x19, -1 # SDModel boundary_value: integer boundary operand
sh1add x19, x19, x13
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 13(x8)
csrrs x19, fflags, x0
li x11, 2415919062
amoxor.w.rl x16, x19, (x11)
clzw x14, x15
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 6(x12)
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f18, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmadd.d f17, f18, f17, f14, dyn
csrrs x18, fflags, x0
c.add x16, x15
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
c.and x15, x15
clzw x15, x14
fence.i
li x20, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x20, x15
flt.s x13, f16, f13
csrrs x15, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x14, x20, (x9)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sext.h x14, x20
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
srai x14, x17, 45
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -8952614399799086111 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -3115071952996938247 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f19, f14, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x14, x13, x18
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x20, 15(x11)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x19, x16, x19
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 14(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f13, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x19, x13
li x11, 2415919054
c.sd x15, 0(x11)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binv x16, x17, x13
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f16, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
clz x15, x16
li x10, 2415919071
amoswap.w.aqrl x14, x14, (x10)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclri x20, x20, 11
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8040587260843767531 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -1597671620990869703 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f15, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x14, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f19, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x20, x16, 1254
fence or, io
srliw x14, x20, 18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f13, f19, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919061
amominu.d.aqrl x14, x13, (x8)
li x19, -1 # SDModel boundary_value: integer boundary operand
sll x13, x19, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x18, x20, (x8)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x13, x14
csrrsi x19, frm, 10
fnmadd.s f18, f16, f16, f17, dyn
csrrs x15, fflags, x0
sub x20, x14, x19
fclass.s x18, f16
csrrs x13, fflags, x0
fcvt.w.s x19, f16, rup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f16, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x18, dyn
csrrs x14, fflags, x0
fsgnjx.d f19, f16, f20
csrrs x16, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x14, x20, -832
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x15, x15, 5
li x10, 2415919043
sd x19, 15(x10)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
minu x13, x18, x20
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f19, 2(x10)
csrrs x20, fflags, x0
fle.s x18, f20, f20
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f17, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x20, 15(x11)
li x16, 1 # SDModel boundary_value: integer boundary operand
c.add x16, x16
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x16, x20
fence.tso
li x18, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x18
csrrs x14, fflags, x0
li x10, 2415919045
amomin.w.aq x17, x20, (x10)
slti x17, x18, -388
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.li x17, 24
fmin.d f13, f13, f13
csrrs x15, fflags, x0
li x12, 2415919032
amomax.d.aq x17, x16, (x12)
fleq.d x19, f14, f13
csrrs x19, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
addi x13, x13, -966
fmul.d f13, f19, f19, rne
csrrs x13, fflags, x0
fence.i
fli.d f15, 0x1.0p-16
csrrs x20, fflags, x0
fmaxm.s f16, f17, f14
csrrs x18, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x15, x20
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x20, x15, x14
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x16, x13
li x9, 2415919032
li x20, 1 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x20, x19, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2012506245 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f17, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 594193420 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 636963304 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f20, f13, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.s f13, f14, f19
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f18, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sh1add x13, x16, x15
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f15, 12(x9)
csrrs x13, fflags, x0
sext.b x18, x16
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x13, x17, x19
fli.d f19, 0x1.0p-16
csrrs x13, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
min x15, x15, x18
li x17, 0 # SDModel boundary_value: integer boundary operand
sh1add x15, x17, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f17, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f17, f15, f14, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x19, x20, (x11)
fcvt.d.s f16, f20
csrrs x15, fflags, x0
li x8, 2415919063
fld f16, 7(x8)
csrrs x13, fflags, x0
flt.d x15, f16, f20
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f18, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x19, x18, 11
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x15, x20, (x10)
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x17, x16, 9
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f20, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.slli x15, 47
li x20, 0 # SDModel boundary_value: integer boundary operand
cpop x16, x20
li x12, 2415919057
amomaxu.w.aq x18, x18, (x12)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x9)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x16, x14, 462
fround.s f18, f18, dyn
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f17, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f19, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x14, x18, x18
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x15, x14
li x20, 1 # SDModel boundary_value: integer boundary operand
slt x14, x20, x20
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x19, x20
li x18, 0 # SDModel boundary_value: integer boundary operand
sh3add x18, x18, x20
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 14(x10)
csrrs x16, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x20, x19, 36
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x19, x17
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x17, x14, x19
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x20, x18, (x10)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x13, x15, 1722
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f16, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.subw x14, x15
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
bext x16, x17, x14
fsgnjn.d f17, f15, f15
csrrs x16, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x13, x19
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x13, x15
li x10, 2415919038
li x13, 1 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x13, x16, (x10)
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 7(x9)
csrrs x17, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
bseti x16, x18, 53
sra x19, x13, x20
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srl x15, x17, x13
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x13, x17, (x9)
li x12, 2415919060
amomin.w.aq x14, x17, (x12)
fmax.d f18, f15, f15
csrrs x18, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x18, x20, 46
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 0(x12)
fnmadd.s f18, f20, f13, f13, rne
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fnmadd.d f16, f15, f15, f13, rtz
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
srliw x20, x13, 12
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f15, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.lu.s x18, f15, rdn
csrrs x13, fflags, x0
mulh x17, x15, x13
li x15, 0 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
froundnx.s f17, f20, dyn
csrrs x17, fflags, x0
lui x13, 724992
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f20, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x16, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x13, x20
fli.d f14, 0x1.0p-16
csrrs x13, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x13, x13, x15
li x8, 2415919053
lb x14, 7(x8)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x16, x16, x20
li x20, 1091113612
li x20, -1 # SDModel boundary_value: integer boundary operand
csrrs x13, dcsr, x20
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x17, rmm
csrrs x15, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
c.addi x17, -11
li x13, -1 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x11, 2415919071
amomax.d x14, x15, (x11)
fence.i
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.lu.d x15, f13, rtz
csrrs x17, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x13, x14, x17
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 12(x8)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x19, x16, x14
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x15, x14, x19
fsgnj.s f18, f15, f15
csrrs x16, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x19, 30
fence.i
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 16(sp)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x17, x14, 39
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x14, x18, -91
fmaxm.d f13, f15, f19
csrrs x18, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 16(x10)
add x13, x18, x16
li x17, -1 # SDModel boundary_value: integer boundary operand
and x16, x17, x13
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x14, x18, (x9)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x13, x18
li x15, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x15, x14
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x16, x13, x14
fence.i
feq.d x17, f19, f17
csrrs x17, fflags, x0
fence.i
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x13, x18, (x11)
li x14, 1 # SDModel boundary_value: integer boundary operand
xori x16, x14, -82
fle.d x19, f18, f16
csrrs x16, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
mul x14, x16, x20
li x19, 1 # SDModel boundary_value: integer boundary operand
ori x18, x19, 1712
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x20, x19
li x19, -1 # SDModel boundary_value: integer boundary operand
sltu x15, x19, x20
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x19, x14, x16
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x17, x13, (x9)
fmul.d f20, f17, f20, dyn
csrrs x18, fflags, x0
fmin.s f15, f20, f13
csrrs x14, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x17, x13, x20
li x9, 2415919068
li x20, -1 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x20, x19, (x9)
andi x18, x20, -63
subw x16, x15, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f15, f20, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmv.d.x f14, x15
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
sub x15, x19, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f17, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x17, x16
li x12, 2415919032
amoor.d.aq x14, x18, (x12)
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 5(x12)
csrrs x14, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x16, x16, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f17, f13, f19, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
andi x14, x17, 2032
li x8, 2415919034
flw f20, 11(x8)
csrrs x15, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f15, f14, f20, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x17, x17
cpop x20, x20
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
clz x19, x15
mulw x19, x17, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x16, x15, x14
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x18, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f17, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
sllw x16, x20, x15
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f18, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 8(x9)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x13, x15, -1649
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sub x15, x19, x16
fmadd.d f19, f16, f14, f14, dyn
csrrs x19, fflags, x0
li x17, -5358354120510480818
li x17, -1 # SDModel boundary_value: integer boundary operand
csrrs x19, mtval2, x17
c.addi x19, 25
csrrci x16, mtval2, 4
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x14, x15, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f14, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x18, x14, x15
fmax.s f19, f20, f15
csrrs x16, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x15, rtz
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 8(x11)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctzw x14, x18
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x18, x13
fence ow, r
fminm.s f17, f16, f17
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f13, f20, f19, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f15, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x15, x20, x20
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x20, x14, 19
c.nop
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x15, x13
li x12, 2415919058
amoadd.d.aqrl x20, x15, (x12)
fadd.d f16, f13, f20, dyn
csrrs x16, fflags, x0
fcvt.w.s x15, f15, dyn
csrrs x14, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 8(sp)
fli.d f13, 0.3125
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f20, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
and x20, x13, x17
bseti x18, x16, 20
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x18, 10(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1435212424 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f16, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
bseti x20, x13, 20
fsqrt.s f18, f19, rdn
csrrs x14, fflags, x0
divuw x19, x18, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
srai x17, x20, 61
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x19, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f13, f16, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
ctzw x14, x16
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x14, x20, (x9)
fsqrt.s f16, f15, dyn
csrrs x19, fflags, x0
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x18, x14, x14
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x14, x19, (x8)
fsub.d f17, f14, f20, dyn
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f20, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
flt.s x13, f19, f19
csrrs x18, fflags, x0
froundnx.s f16, f16, dyn
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f15, f17, f19, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f16, f14, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 4(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f19, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x15
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x12)
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x15, x17, x13
li x18, 0 # SDModel boundary_value: integer boundary operand
sraiw x17, x18, 20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x14, x16
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x20, 5(x9)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x16, x16, x17
c.lui x19, 0x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f14, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
addi x20, x16, 737
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f20, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x20, x13
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x14, x17, x13
sll x15, x14, x19
li x19, -1 # SDModel boundary_value: integer boundary operand
sraiw x17, x19, 8
li x18, 1 # SDModel boundary_value: integer boundary operand
andi x15, x18, -920
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x14, x14, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919039
amoadd.d x20, x13, (x10)
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x19, rtz
csrrs x18, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 12(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.li x14, -1
li x14, 1 # SDModel boundary_value: integer boundary operand
add.uw x17, x14, x20
fdiv.s f20, f15, f15, rmm
csrrs x13, fflags, x0
c.ebreak
slliw x18, x20, 4
li x17, 0 # SDModel boundary_value: integer boundary operand
bclr x20, x17, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsub.d f19, f20, f20, dyn
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.li x20, -10
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x18, x14, x14
mulhsu x16, x16, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f20, f18, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fround.s f17, f15, dyn
csrrs x18, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x16, x16, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f19, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x19, 10
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x18, x18, (x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f19, f20, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sra x18, x19, x19
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x18, x20, 29
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 1(x11)
csrrs x14, fflags, x0
fmsub.d f20, f18, f18, f15, dyn
csrrs x13, fflags, x0
fadd.s f13, f16, f16, rne
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2074101880 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2456041729 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f18, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x13, x13, x16
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x19, x19, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f14, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f19, f18, f13, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919058
amomax.w.rl x16, x14, (x8)
li x8, 2415919062
c.lw x15, 12(x8)
fle.s x18, f18, f14
csrrs x19, fflags, x0
remu x14, x15, x16
li x9, 2415919055
amoor.w.aq x13, x14, (x9)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x14
csrrs x18, fflags, x0
li x8, 2415919033
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x14, x18, (x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f13, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x18, x14, x20
li x8, 2415919065
li x13, -1 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x13, x15, (x8)
sh1add x18, x15, x14
fleq.s x15, f16, f16
csrrs x18, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x14, 48
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
max x15, x18, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x14, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f16, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnj.d f18, f18, f18
csrrs x15, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sext.b x16, x17
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
mulhu x13, x20, x18
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x13, x16, x19
li x14, 0 # SDModel boundary_value: integer boundary operand
clz x13, x14
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x14, x16
li x18, 0 # SDModel boundary_value: integer boundary operand
sext.h x20, x18
li x11, 2415919072
fld f16, 11(x11)
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f14, f16, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
subw x16, x16, x19
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
bext x13, x14, x16
li x11, 2415919052
amoor.d x13, x16, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x18, 10(x8)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x19, rdn
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x13, x14
c.nop
div x19, x13, x19
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x16, x17, 30
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
bset x17, x19, x18
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 10(x9)
slt x20, x18, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x20, x16, (x8)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x14, x16, x19
li x10, 2415919058
lh x13, 4(x10)
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 10(x12)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x20, x14
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f20, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f19, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f20, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
sh1add.uw x18, x18, x20
fmaxm.d f18, f18, f14
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f16, f17, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsub.s f16, f18, f20, dyn
csrrs x17, fflags, x0
fadd.s f18, f18, f15, rup
csrrs x17, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x20, x16, (x10)
fcvt.l.d x13, f15, dyn
csrrs x15, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f15, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x20, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f13, f15, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x19, x19, x13
fminm.s f15, f18, f15
csrrs x14, fflags, x0
fcvt.d.lu f13, x13, rdn
csrrs x20, fflags, x0
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x16, 13(x9)
fadd.d f19, f14, f16, dyn
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f20, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fli.s f18, 0x1.0p-8
csrrs x16, fflags, x0
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x17, 5(x8)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x16, 0 # SDModel boundary_value: integer boundary operand
zext.h x17, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -5386535688063281914 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f13, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x20, x15, 34
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x18, x15, 25
li x17, 0 # SDModel boundary_value: integer boundary operand
max x15, x17, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
ori x15, x14, -463
c.ebreak
li x17, 0 # SDModel boundary_value: integer boundary operand
sext.h x16, x17
fmul.d f13, f15, f15, dyn
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f14, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.wu.d x15, f13, rdn
csrrs x16, fflags, x0
fleq.d x14, f19, f20
csrrs x13, fflags, x0
fli.s f14, 1.5
csrrs x16, fflags, x0
fence.i
fence rw, orw
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x19, x20, x13
li x17, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x17, x20
li x19, 1 # SDModel boundary_value: integer boundary operand
slt x18, x19, x20
li x14, 5745157076600709297
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x18, instret, x14
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x19, x18, (x12)
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x19
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f20, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x14, 15
li x13, -1 # SDModel boundary_value: integer boundary operand
andi x18, x13, -1239
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x19, x20, (x12)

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