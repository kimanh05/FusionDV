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
li x13, 0x876d3c02337db87d
li x14, 0xc3dee15111bbb6a5
li x15, 0xc92d3c18b826240a
li x16, 0x4819acb57b36b901
li x17, 0xae791c8ec267f40c
li x18, 0xdba7f824db0e72f8
li x19, 0x38fed876d0b79f67
li x20, 0xd9c1a5d49a57c03
li x8, 0x3670c9131442e636
fmv.d.x f13, x8
li x8, 0xce29c37ee3c825ea
fmv.d.x f14, x8
li x8, 0x7d0361a33b07f11a
fmv.d.x f15, x8
li x8, 0xd89dab89082b221d
fmv.d.x f16, x8
li x8, 0xfb46d9b38a0d18cd
fmv.d.x f17, x8
li x8, 0xfb2b8cec26bca006
fmv.d.x f18, x8
li x8, 0x9c36d4ee90f09eea
fmv.d.x f19, x8
li x8, 0xaa4e7d8942ece0ce
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3162ed0ece2ad456
sd x10, 0(x9)
li x10, 0x33f40df57098d11
sd x10, 8(x9)
li x10, 0xed62ccb7276a90f2
sd x10, 16(x9)
li x10, 0xcd2b631ce18b15fe
sd x10, 24(x9)
li x10, 0x5b511b662623a960
sd x10, 32(x9)
li x10, 0xb1684c8dbdc50365
sd x10, 40(x9)
li x10, 0xfc573c633a75da24
sd x10, 48(x9)
li x10, 0x9f050e81c67b2f9d
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f15, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 4(sp)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x14, x19, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f19, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
sext.b x19, x15
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x19, x13, 515
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 8(x8)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x15, x19, (x8)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x9)
fence.i
fence.i
li x15, 6740473432013201322
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x20, mtval, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f19, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
addiw x17, x16, -952
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 10(x12)
fmsub.s f16, f18, f19, f19, rtz
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f18, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
zext.h x19, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f18, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w x15, x18, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f16, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x13, x18, 63
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.rl x19, x18, (x9)
csrrwi x16, fcsr, 10
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x19, x20
li x18, 1 # SDModel boundary_value: integer boundary operand
sh1add x20, x18, x19
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x16, 12(x12)
li x18, 1 # SDModel boundary_value: integer boundary operand
sllw x18, x18, x14
li x14, 1 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 6(x10)
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 2(x11)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x16, x18, x14
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x15, x19, (x12)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x19, x17, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f15, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x16, x17
fsgnjn.d f20, f20, f20
csrrs x17, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sub x16, x19, x19
li x9, 2415919052
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x20, x14, (x9)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.rl x18, x18, (x12)
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x15
csrrs x18, fflags, x0
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 10(x11)
csrrs x16, fflags, x0
c.nop
lui x19, 208896
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f16, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f15, f16, f14, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x20, x14
fli.d f17, 0x1.0p-4
csrrs x19, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x20, x19, x14
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x15, x14, 1484
li x18, 1 # SDModel boundary_value: integer boundary operand
c.slli x18, 46
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x20, x14
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 6(x11)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x18, x13, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f15, f14, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x14, x18
fmsub.d f16, f18, f18, f15, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f17, f16, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919048
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x16, x17, (x8)
csrrci x16, fcsr, 28
fli.d f18, 128.0
csrrs x17, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srli x13, 1
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x19, x16, 8
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x15, x13, x16
li x19, -1 # SDModel boundary_value: integer boundary operand
bseti x18, x19, 60
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x20, x16, (x8)
li x14, 0 # SDModel boundary_value: integer boundary operand
c.mv x14, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f14, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x13, x16, x15
fnmsub.d f15, f17, f20, f20, rup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f19, f15, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x20, x19, 37
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f20, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x17, 8(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f20, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919058
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x14, x17, (x9)
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 1(x12)
li x11, 2415919064
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x18, x17, (x11)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x17, x13, x15
li x17, 0 # SDModel boundary_value: integer boundary operand
bclri x20, x17, 51
fminm.d f13, f18, f19
csrrs x20, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
bext x13, x17, x13
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x16, 11(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x15, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x13, x18, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fminm.s f18, f18, f14
csrrs x19, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
andi x16, x13, 593
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x20, x20
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
fence.i
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x15, x14
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f17, f14, f20, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x18, x16, x13
li x8, 2415919045
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x13, x13, (x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f13, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x13, x15
li x12, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 13(x12)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x14, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x14, x16, (x10)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x17
csrrs x19, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
slti x14, x13, 404
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x19, x14, x18
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x19, x17, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f14, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x14, x19, x17
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x13, x14, 18
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x15, 0(sp)
li x14, -1 # SDModel boundary_value: integer boundary operand
slliw x20, x14, 6
li x19, -1 # SDModel boundary_value: integer boundary operand
slti x14, x19, 1409
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f13, f19, f15, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fli.d f15, min
csrrs x14, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x19, rtz
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f15, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f20, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x19, x13, -1792
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x20, 50
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f13, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.d f18, f14, f16
csrrs x17, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x14, x19, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f13, f19, f13, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
ori x19, x17, 107
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 9(x10)
fence.i
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 4(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f14, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 4(x12)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x15, x20, x19
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x19, x18, 26
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x13, 9(x9)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x19, x13, x18
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x20, x19
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x15, x16, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x20
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x16, x15, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x13, x19, 39
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 2(x8)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 0(sp)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
add x19, x18, x18
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x14, x13
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x19, x15
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x19, -27
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x17, x15
fltq.d x17, f20, f14
csrrs x17, fflags, x0
fmadd.d f13, f15, f15, f13, rup
csrrs x16, fflags, x0
fminm.s f16, f19, f13
csrrs x13, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 0(x8)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x13, x16, x14
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x18, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x19, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x15, x18, (x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f16, f13, f15, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f13, 16(x10)
csrrs x14, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x15, x20
li x13, -1 # SDModel boundary_value: integer boundary operand
c.or x14, x13
fmaxm.d f16, f19, f20
csrrs x14, fflags, x0
fsgnjn.s f19, f17, f17
csrrs x15, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x13, x19, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f15, f17, f14, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
fmadd.s f19, f20, f20, f14, rmm
csrrs x17, fflags, x0
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x15, 14(x11)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x13, 0(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x15, x18, (x9)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x16
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f20, f14, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x13, x18
fmsub.d f18, f17, f14, f14, dyn
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x14, x17, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f20, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f17, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x18, x14, x18
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x16, 0(sp)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x16, x13, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f19, f17, f18, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f14, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919061
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x17, x15, (x8)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x18, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f16, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 1(x11)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x17, x14
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f20, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x13, x15
li x18, 0 # SDModel boundary_value: integer boundary operand
mulw x18, x18, x19
li x19, 1 # SDModel boundary_value: integer boundary operand
xori x13, x19, 1263
fmin.s f14, f14, f14
csrrs x18, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x18, x16, x20
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x15, rmm
csrrs x14, fflags, x0
fli.s f17, 0.75
csrrs x17, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x17, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f19, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmadd.s f16, f16, f19, f19, rmm
csrrs x18, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x15, x14, (x10)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x18, x13, (x9)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x19, x19, x15
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
bset x20, x18, x17
fadd.d f15, f20, f20, rup
csrrs x19, fflags, x0
c.li x13, -29
fmaxm.d f18, f13, f15
csrrs x20, fflags, x0
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 4(x10)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x20, x17
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x17, 0(sp)
fleq.d x19, f15, f18
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f15, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmadd.s f16, f17, f17, f15, dyn
csrrs x19, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
mulhsu x15, x14, x14
li x16, -1 # SDModel boundary_value: integer boundary operand
sll x19, x16, x16
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x13, 16(sp)
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x17, x19
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x17, x14, 24
li x11, 2415919070
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x16, x17, (x11)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.rl x14, x14, (x10)
li x13, -1 # SDModel boundary_value: integer boundary operand
srlw x13, x13, x14
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 8(x11)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x15, x18
li x9, 2415919068
li x14, 1 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x14, x13, (x9)
fltq.d x17, f20, f16
csrrs x15, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x15, x19, x15
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 16(x10)
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f20, 9(x12)
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f17, f18, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x15, x13
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x15, x17, x18
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x16, dyn
csrrs x13, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
sra x14, x20, x16
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 12(x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2452167063538653815 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -2351914672182846473 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f18, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.and x13, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x17, x19, (x8)
li x9, 2415919044
li x14, -1 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x14, x13, (x9)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
ctzw x20, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f20, f15, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x19, x14
fmaxm.d f16, f19, f19
csrrs x14, fflags, x0
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 7(x12)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.andi x14, 29
c.lui x15, 0x1b
li x13, 0 # SDModel boundary_value: integer boundary operand
c.andi x13, -23
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x19, x19, x16
li x15, 0 # SDModel boundary_value: integer boundary operand
sh2add x17, x15, x20
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x18, x18, (x8)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x13, x15, 47
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x14, x19
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x20, x15, 27
fltq.s x20, f19, f13
csrrs x18, fflags, x0
li x10, 2415919064
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x17, x20, (x10)
li x20, 0 # SDModel boundary_value: integer boundary operand
ctz x18, x20
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f17, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x13, x16
li x20, 3953734929110300926
li x20, -1 # SDModel boundary_value: integer boundary operand
csrrw x20, mscratch, x20
li x19, -1 # SDModel boundary_value: integer boundary operand
sext.b x16, x19
li x11, 2415919052
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x19, x13, (x11)
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 3(x12)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x18, rdn
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x16, x13, x16
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x18, x17, (x11)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 0(x9)
fminm.s f16, f19, f16
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f18, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f14, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 0(x12)
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x16, 4(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
clzw x20, x18
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x13, x13, x20
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 5(x9)
csrrs x18, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x14, x17, x15
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x13, rup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsgnjn.d f18, f18, f18
csrrs x16, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x14, x13, 1701
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x15, 58
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x17, x17, -130
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f19, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.d f14, f13, f13
csrrs x17, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
subw x17, x16, x18
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x15, x13
fminm.s f14, f15, f16
csrrs x16, fflags, x0
fsgnjx.s f18, f16, f16
csrrs x15, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x13
csrrs x20, fflags, x0
fsgnjx.s f13, f15, f15
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f18, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f19, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x14, x14
fnmsub.s f18, f19, f15, f15, dyn
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f18, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x20, x20, 195
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f16, f14, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 11(x12)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sext.h x20, x18
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f15, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
slti x14, x15, -1265
csrrci x18, frm, 0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x20, x17, 35
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x15
csrrs x17, fflags, x0
c.ebreak
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 9(x11)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
bclr x15, x14, x17
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 16(sp)
fli.d f14, nan
csrrs x17, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
bclri x19, x19, 58
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x18, x18, x15
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x15, x19, x19
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x14, rne
csrrs x16, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
slliw x17, x19, 1
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x13, x14
fltq.d x19, f17, f17
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f18, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
andi x13, x18, 1685
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x17, x15, (x8)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x15, x18, (x11)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x15, x13, x20
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x15, x17, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f17, f19, f14, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 8(x8)
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x20, 9(x9)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x16
csrrs x15, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x13, x14
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.li x14, 12
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
bext x18, x17, x15
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x17, 9(x8)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 8(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f20, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x19, x20, (x11)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x17, x18, (x11)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x14, 63
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f14, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x19, dyn
csrrs x13, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
srl x18, x20, x18
li x19, -1 # SDModel boundary_value: integer boundary operand
orc.b x14, x19
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sub x15, x15, x13
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 15(x8)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x17, rmm
csrrs x20, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
bclri x16, x18, 10
fminm.d f19, f19, f20
csrrs x13, fflags, x0
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 1(x9)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x13
csrrs x14, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x15, x19
fence.i
li x15, 0 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x15, dyn
csrrs x17, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.or x13, x13
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x13, -12
fli.s f20, 32768.0
csrrs x17, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x13, 17
li x16, 0 # SDModel boundary_value: integer boundary operand
c.addiw x16, -24
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x15, 9(x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f13, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x18, x16, (x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f18, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f14, f20, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919072
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x19, x19, (x9)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x19, x17, x13
li x19, 1 # SDModel boundary_value: integer boundary operand
maxu x17, x19, x13
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x15, rne
csrrs x14, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f16, 8(x8)
csrrs x17, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x19, x15, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f15, f17, f20, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x14, rmm
csrrs x17, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x17, x18, -643
li x8, 2415919044
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x20, x17, (x8)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x13, x14, x14
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srli x14, 49
c.ebreak
li x20, 0 # SDModel boundary_value: integer boundary operand
binv x17, x20, x18
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x15, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f19, f16, f18, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x15, x15
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.rl x15, x13, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f14, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f13, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmaxm.d f17, f15, f20
csrrs x15, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
bclr x18, x16, x18
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x18, x13, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f18, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
srai x13, x18, 53
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
max x19, x19, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mul x18, x19, x13
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f14, f15, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x16, x17
li x16, 0 # SDModel boundary_value: integer boundary operand
addi x15, x16, -1136
li x15, -1 # SDModel boundary_value: integer boundary operand
sh3add x17, x15, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
srl x17, x20, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f15, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f15, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
slt x19, x18, x19
li x11, 2415919072
li x17, 1 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x17, x13, (x11)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
clz x18, x20
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 0(x8)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x13, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x19
csrrs x15, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
mulhsu x16, x14, x20
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sra x13, x19, x16
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x19, x15, 63
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x19, x16, x16
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x13, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f15, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x18, x15, x16
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x15, 3
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f16, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x14, x13
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x16, x15, x20
li x18, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x18, x16
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x18, 0(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f15, f20, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x17, rup
csrrs x15, fflags, x0
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x14, 3(x9)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bset x17, x15, x19
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 12(x10)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x15, x13, x20
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 16(x9)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x13, 45
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x17, x14, 41
li x19, 1 # SDModel boundary_value: integer boundary operand
sext.b x17, x19
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
bset x13, x14, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f18, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x20, x20, x16
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x15, 12(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x18, x14, 36
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x15, x20, (x8)
fmadd.s f18, f20, f17, f17, rmm
csrrs x13, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x14, x16, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x15, x20, -1302
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f18, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f17, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f13, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srai x15, 6
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 8(x9)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x14, x19, (x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 297190659 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1267621560 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f13, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srai x14, 47
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x16, x17, 2019
fminm.s f18, f19, f17
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f16, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fleq.d x16, f14, f19
csrrs x20, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x17, x16, x15
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x18, x16
li x15, -1 # SDModel boundary_value: integer boundary operand
srli x16, x15, 22
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binv x14, x20, x19
li x20, 1 # SDModel boundary_value: integer boundary operand
mulhsu x15, x20, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -4736940624747028518 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 3061095737316358666 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f15, f19, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fnmadd.d f13, f16, f16, f20, dyn
csrrs x20, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
xor x20, x20, x15
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 5(x12)
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f15, f16, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
binvi x19, x18, 37
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x18, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f18, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
xori x20, x15, 2005
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x19, dyn
csrrs x15, fflags, x0
fence.i
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x19, x15
li x17, 1 # SDModel boundary_value: integer boundary operand
c.mv x18, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f17, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f15, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fleq.d x18, f18, f17
csrrs x20, fflags, x0
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x13, x19
fli.s f13, 0x1.0p-7
csrrs x17, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.andi x15, 28
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x16, x19, 1064
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x18, 44
li x20, 1 # SDModel boundary_value: integer boundary operand
sub x16, x20, x15
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x19, x16, 853
li x16, -1 # SDModel boundary_value: integer boundary operand
maxu x18, x16, x15
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x14, x18, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
mul x17, x16, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f18, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f13, f17, f18, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add.uw x20, x20, x15
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x20, x20, (x11)
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x20, x18
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x17, x13, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x15, x13
li x19, 1 # SDModel boundary_value: integer boundary operand
orc.b x17, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x13, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f19, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.rl x13, x17, (x10)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x19, x14, x17
fence w, w
fltq.s x14, f15, f15
csrrs x15, fflags, x0
fli.s f19, 0.875
csrrs x15, fflags, x0
fence.i
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 11(x11)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x17, x18
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x19, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x14, rmm
csrrs x16, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x15, rup
csrrs x13, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
xor x16, x20, x16
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x19, x17, -1181
fminm.s f14, f15, f20
csrrs x20, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x20, x16, 296
li x14, -1669606306635745472
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x16, dscratch0, x14
li x18, 0 # SDModel boundary_value: integer boundary operand
sllw x16, x18, x16
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x15, x16, x14
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x20, x13, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f17, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x20, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 8(x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f15, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919035
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x16, x18, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f14, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srl x16, x17, x17
li x20, -1 # SDModel boundary_value: integer boundary operand
cpopw x15, x20
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x20, x13, x17
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f16, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x14, x20, (x11)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x20, x19, x17
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x15, x18, 55
li x13, 1 # SDModel boundary_value: integer boundary operand
bclri x18, x13, 15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x15, x13, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fltq.s x14, f15, f14
csrrs x19, fflags, x0
fmaxm.d f20, f20, f19
csrrs x17, fflags, x0
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 13(x11)
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f20, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f19, 0(x11)
csrrs x14, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 4(sp)
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x16, rtz
csrrs x14, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x19, x13, x17
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
ctzw x15, x20
fence iorw, rw
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f18, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 8(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f16, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x16
csrrs x20, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x14, x19, (x8)
c.li x20, 22
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x15, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x15, x15, -1521
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f14, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x16, 12(sp)
li x19, 1 # SDModel boundary_value: integer boundary operand
zext.h x18, x19
li x12, 2415919048
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x20, x13, (x12)
fltq.d x15, f15, f20
csrrs x16, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
ctzw x14, x18
fltq.d x20, f17, f15
csrrs x18, fflags, x0
li x11, 2415919057
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x15, x15, (x11)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.rl x20, x13, (x10)
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x16, x18
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 11(x12)
csrrs x13, fflags, x0
fminm.s f20, f19, f19
csrrs x18, fflags, x0
li x9, 2415919066
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x16, x15, (x9)
li x19, 1 # SDModel boundary_value: integer boundary operand
c.addiw x19, -15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f16, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x20, x18, x13
fence.i
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 4(x12)
li x14, 1 # SDModel boundary_value: integer boundary operand
sltu x13, x14, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
slli x18, x15, 63
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x18, 16(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f20, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f13, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x18
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x13, x18, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x14, 33
fli.s f17, 16.0
csrrs x14, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 8(sp)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x14, dyn
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1261939171 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f19, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x19, dyn
csrrs x13, fflags, x0
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 10(x9)
fence.i
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f14, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x20
csrrs x18, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x16, x14, 11
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f18, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f20, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fnmadd.d f14, f19, f19, f14, rtz
csrrs x20, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x16, x19, x20
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f17, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x19, x20, 16
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f18, 1(x9)
csrrs x18, fflags, x0
c.li x13, -16
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x19, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4289701883 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2407790698 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f16, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
max x15, x19, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f17, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x19, x20, (x11)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x16, x14, (x8)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x19, x15
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x20, x15, 3
fence.i
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x18, x19
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srli x14, 32
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x14, dyn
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