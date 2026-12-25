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
li x13, 0x7d391d87cf5c9f79
li x14, 0xe3364459d69e8928
li x15, 0x22eac4c949d21e8f
li x16, 0x569e252542093747
li x17, 0xf954f3bf57c099f3
li x18, 0x1d4b8fa8889a5470
li x19, 0xfb9cb3f83577dda6
li x20, 0x1cef75b6dbd12af2
li x8, 0x59b2ddddd0739cc2
fmv.d.x f13, x8
li x8, 0xdc56ba3dd94e3729
fmv.d.x f14, x8
li x8, 0x5e396fbc8695179c
fmv.d.x f15, x8
li x8, 0xe11e0e63bb9da21f
fmv.d.x f16, x8
li x8, 0xe6a02fdded69f0c1
fmv.d.x f17, x8
li x8, 0x8980dd10096d1e35
fmv.d.x f18, x8
li x8, 0x95390fc7b3def4e3
fmv.d.x f19, x8
li x8, 0x92e6c1d20210d3f8
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6652e6a6d36b8895
sd x10, 0(x9)
li x10, 0xe5db614aa8bc215c
sd x10, 8(x9)
li x10, 0x98a1acaa2e0a80dd
sd x10, 16(x9)
li x10, 0x9a4c17426b579181
sd x10, 24(x9)
li x10, 0xffcfed95a990196
sd x10, 32(x9)
li x10, 0x467225894e5698ce
sd x10, 40(x9)
li x10, 0x1a81761b79a3073b
sd x10, 48(x9)
li x10, 0xa30aa5dbff101fb8
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x14, x15, x17
min x15, x20, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f13, f14, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x18, x20, 9
sh2add x15, x14, x20
li x10, 2415919037
c.lw x13, 8(x10)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x13, x18, (x8)
fmv.d.x f20, x20
csrrs x18, fflags, x0
fence.i
fcvt.s.lu f19, x19, rne
csrrs x17, fflags, x0
slli x16, x18, 20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4148833655 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f18, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fli.d f15, 0.75
csrrs x18, fflags, x0
csrrwi x16, frm, 24
li x14, 1 # SDModel boundary_value: integer boundary operand
srl x14, x14, x14
add.uw x17, x18, x14
xor x17, x17, x17
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slli x19, x14, 2
fsgnjn.d f14, f20, f16
csrrs x19, fflags, x0
li x8, 2415919051
li x14, -1 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x14, x17, (x8)
c.lui x14, 0xfffe9
mul x13, x16, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f18, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919062
amoor.d.aqrl x15, x17, (x9)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x19, x14, (x10)
fence.i
li x12, 2415919041
amoxor.d.aqrl x13, x20, (x12)
li x17, 139
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x18, fcsr, x17
slli.uw x20, x18, 28
fdiv.d f13, f14, f20, dyn
csrrs x20, fflags, x0
fence.i
li x10, 2415919072
amomin.w.aq x13, x18, (x10)
remw x13, x19, x15
fsgnj.s f20, f13, f17
csrrs x20, fflags, x0
c.ebreak
srliw x17, x19, 0
slliw x18, x19, 30
li x16, 1 # SDModel boundary_value: integer boundary operand
cpop x13, x16
fround.d f15, f16, rmm
csrrs x16, fflags, x0
fmax.s f16, f19, f13
csrrs x17, fflags, x0
mul x20, x18, x14
csrrwi x17, frm, 25
and x19, x16, x15
li x12, 2415919054
c.sd x15, 8(x12)
li x8, 2415919070
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x19, x13, (x8)
fle.d x19, f13, f17
csrrs x14, fflags, x0
fmv.d.x f15, x17
csrrs x20, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x14, x20
li x8, 2415919061
lb x20, 11(x8)
li x9, 2415919051
fld f13, 7(x9)
csrrs x16, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f15, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
clz x16, x16
fminm.s f17, f13, f14
csrrs x14, fflags, x0
li x12, 2415919060
flw f20, 4(x12)
csrrs x16, fflags, x0
li x11, 2415919046
sd x14, 16(x11)
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x16, 9(x12)
fence.i
ori x14, x16, -1068
c.andi x13, 4
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x18, x13
fmaxm.d f16, f13, f16
csrrs x17, fflags, x0
bclr x16, x13, x14
fmaxm.s f18, f14, f16
csrrs x13, fflags, x0
andi x18, x14, -138
srl x15, x15, x13
li x19, 0 # SDModel boundary_value: integer boundary operand
addi x17, x19, -1232
fmin.s f14, f20, f16
csrrs x14, fflags, x0
c.nop
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f15, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
or x16, x15, x20
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f14, 0(x9)
csrrs x13, fflags, x0
fmv.x.w x14, f19
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f15, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
sh3add x18, x15, x14
fnmsub.s f19, f19, f20, f14, rne
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f18, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x16, x13, 63
binvi x18, x14, 47
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f14, f17, f16, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fle.d x13, f20, f14
csrrs x16, fflags, x0
li x18, -1821791477382620152
csrrs x13, instret, x18
c.srai x14, 27
mulhsu x18, x18, x17
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x15, rne
csrrs x20, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x18, x20, x20
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 12(x9)
csrrs x14, fflags, x0
li x10, 2415919051
amoadd.w.aqrl x18, x18, (x10)
bseti x18, x14, 50
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x20, 0(x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -8895318242261195185 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 414088810614650121 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f16, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
or x19, x20, x18
flt.s x20, f16, f13
csrrs x17, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x20, x14, -441
fsqrt.d f18, f18, rdn
csrrs x15, fflags, x0
c.add x18, x18
fcvt.d.l f13, x17, rtz
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x18, x14, 1306
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x19, x17, (x12)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x14, x16, x19
li x8, 2415919047
fsd f17, 1(x8)
csrrs x13, fflags, x0
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 8(x10)
li x12, 2415919059
lw x16, 10(x12)
fleq.s x18, f14, f13
csrrs x14, fflags, x0
fmv.d.x f17, x14
csrrs x19, fflags, x0
fcvt.d.l f16, x13, rmm
csrrs x17, fflags, x0
li x12, 2415919047
fsd f19, 9(x12)
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f20, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 14(x9)
li x2, 2415919053
c.lwsp x20, 4(sp)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f20, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fle.s x17, f19, f19
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f15, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fnmadd.d f17, f13, f17, f14, rtz
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f19, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f16, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x19, x15, x17
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x15, dyn
csrrs x20, fflags, x0
fli.s f15, 1.0
csrrs x19, fflags, x0
fmv.x.d x19, f18
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x20, rtz
csrrs x17, fflags, x0
fmv.d.x f18, x14
csrrs x13, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.rl x18, x14, (x8)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x15, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x18, x15, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f14, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x13, x17, (x12)
fmaxm.d f15, f13, f18
csrrs x17, fflags, x0
fcvt.w.d x13, f17, rtz
csrrs x13, fflags, x0
li x12, 2415919046
amomin.d.aqrl x17, x17, (x12)
fcvt.l.d x20, f18, rup
csrrs x20, fflags, x0
fcvtmod.w.d x17, f18, rtz
csrrs x16, fflags, x0
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x20, x15
fcvt.d.wu f17, x19
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x15, x15, (x10)
li x12, 2415919064
c.sw x14, 8(x12)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x14, x14, x19
fmaxm.s f14, f19, f13
csrrs x17, fflags, x0
fnmadd.d f13, f15, f16, f16, rmm
csrrs x14, fflags, x0
mulhu x15, x19, x14
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x17, x13, (x12)
fence.i
li x2, 2415919065
c.ldsp x15, 16(sp)
ctz x20, x15
bclri x20, x13, 26
andi x14, x18, -688
fcvt.s.w f18, x13, rmm
csrrs x13, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x18, 16(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x13, 16(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f15, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.lu.s x14, f18, rmm
csrrs x14, fflags, x0
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x16, 16(x8)
fcvt.wu.s x20, f14, rup
csrrs x16, fflags, x0
fence.tso
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x19, x16, x19
li x16, -1 # SDModel boundary_value: integer boundary operand
srai x13, x16, 5
fence.i
li x12, 2415919067
li x20, -1 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x20, x18, (x12)
fmadd.d f16, f17, f17, f17, dyn
csrrs x14, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 4(sp)
li x9, 2415919037
c.sw x15, 0(x9)
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x17, 13(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f19, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsqrt.s f17, f13, rmm
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f16, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x16, x18, 1972
li x2, 2415919051
c.ldsp x20, 8(sp)
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 3(x12)
csrrs x14, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
maxu x16, x13, x14
fmaxm.d f14, f17, f15
csrrs x15, fflags, x0
li x11, 2415919067
fsd f18, 12(x11)
csrrs x19, fflags, x0
fcvt.wu.d x20, f17, dyn
csrrs x14, fflags, x0
li x10, 2415919052
amoand.d x15, x20, (x10)
fsqrt.d f19, f20, dyn
csrrs x15, fflags, x0
li x8, 2415919060
amomaxu.d.aq x14, x18, (x8)
clz x13, x19
c.li x19, -6
fmadd.s f16, f13, f13, f15, rne
csrrs x17, fflags, x0
fcvt.s.l f17, x20, dyn
csrrs x19, fflags, x0
li x9, 2415919041
fld f16, 9(x9)
csrrs x19, fflags, x0
sllw x17, x18, x14
feq.s x17, f14, f13
csrrs x20, fflags, x0
and x14, x13, x20
remuw x20, x16, x19
li x11, 2415919064
amoadd.d.rl x14, x20, (x11)
remw x20, x13, x14
divw x20, x19, x20
li x14, -1 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.rl x14, x17, (x12)
li x13, 1 # SDModel boundary_value: integer boundary operand
bext x17, x13, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsqrt.d f13, f19, dyn
csrrs x19, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
slliw x19, x13, 25
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x19, dyn
csrrs x13, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x19, x15, 38
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x20, 12(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f17, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x13, x20, 35
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x17, x16
cpop x13, x20
fsub.d f17, f14, f14, rmm
csrrs x13, fflags, x0
li x10, 2415919043
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x15, x15, (x10)
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 5(x9)
fcvt.l.s x17, f17, dyn
csrrs x14, fflags, x0
fcvt.lu.d x13, f15, rdn
csrrs x13, fflags, x0
fsub.d f15, f16, f14, rtz
csrrs x15, fflags, x0
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 6(x12)
csrrs x17, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x13, x20
fleq.s x16, f19, f18
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f13, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsqrt.s f20, f20, dyn
csrrs x14, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x14, 12(x8)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.mv x15, x15
fltq.s x17, f15, f14
csrrs x14, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x16, x19, (x8)
fence.i
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 1(x8)
fcvt.s.l f20, x18, rdn
csrrs x19, fflags, x0
fence.i
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x17, x14
feq.d x20, f13, f17
csrrs x17, fflags, x0
fleq.d x14, f18, f19
csrrs x20, fflags, x0
addi x18, x20, -1018
fmv.w.x f15, x16
csrrs x17, fflags, x0
sh1add x14, x17, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.addiw x16, 24
fli.d f19, 0x1.0p-7
csrrs x17, fflags, x0
fround.d f14, f16, dyn
csrrs x13, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 16(sp)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x19, rmm
csrrs x19, fflags, x0
li x10, 2415919046
sd x16, 3(x10)
fsgnjn.s f17, f18, f20
csrrs x13, fflags, x0
c.subw x13, x13
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x20, x19, x18
froundnx.d f19, f14, dyn
csrrs x19, fflags, x0
fdiv.d f13, f18, f15, dyn
csrrs x17, fflags, x0
fnmsub.s f15, f17, f14, f15, rtz
csrrs x16, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x13, x15, (x9)
fmax.s f14, f16, f14
csrrs x16, fflags, x0
clz x18, x16
bclri x17, x14, 10
remw x18, x19, x13
li x2, 2415919035
c.ldsp x16, 0(sp)
fmax.s f17, f13, f17
csrrs x16, fflags, x0
fround.s f15, f15, rup
csrrs x14, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x19, x18, x18
li x8, 2415919045
amomax.d.aqrl x14, x16, (x8)
fmaxm.s f20, f17, f14
csrrs x17, fflags, x0
divu x19, x18, x17
sltiu x16, x14, -1228
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binvi x18, x17, 28
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x13, x19, x20
li x2, 2415919061
c.swsp x20, 8(sp)
csrrsi x15, dscratch0, 7
c.lui x16, 0x1a
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f15, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
min x16, x16, x16
fsqrt.s f18, f19, rmm
csrrs x16, fflags, x0
fmsub.s f19, f14, f15, f20, dyn
csrrs x18, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
binvi x17, x14, 22
li x18, -1 # SDModel boundary_value: integer boundary operand
binv x15, x18, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.srli x14, 24
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f14, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fround.d f19, f13, rup
csrrs x17, fflags, x0
c.srli x14, 4
li x12, 2415919034
amoand.d.aq x18, x14, (x12)
slt x14, x15, x16
fsgnj.s f18, f13, f14
csrrs x18, fflags, x0
fcvtmod.w.d x14, f14, rtz
csrrs x17, fflags, x0
slliw x15, x14, 21
div x18, x16, x15
fsgnj.s f18, f14, f17
csrrs x15, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x16, x16, x15
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x20, x19, -745
clzw x18, x14
li x8, 2415919054
sb x20, 13(x8)
sh1add x16, x19, x13
remu x19, x15, x18
c.li x16, 10
li x13, 0 # SDModel boundary_value: integer boundary operand
ctzw x17, x13
fence.i
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 4(x9)
fsgnjn.d f20, f15, f15
csrrs x16, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
srl x13, x17, x20
fence o, w
fle.s x19, f13, f13
csrrs x19, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
slliw x14, x18, 0
c.ebreak
fltq.d x13, f19, f15
csrrs x18, fflags, x0
li x12, 2415919036
c.sw x14, 16(x12)
and x19, x19, x18
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srli x20, x13, 22
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
addw x20, x15, x14
slti x13, x20, 167
divw x18, x16, x15
li x10, 2415919040
amomin.w.rl x15, x17, (x10)
add.uw x15, x17, x19
li x13, -1 # SDModel boundary_value: integer boundary operand
srli x18, x13, 48
li x12, 2415919038
amoswap.d.aq x16, x14, (x12)
sltu x15, x16, x18
fcvt.s.w f17, x15, rdn
csrrs x14, fflags, x0
fmsub.d f14, f17, f20, f15, dyn
csrrs x14, fflags, x0
fli.d f20, 0x1.0p-15
csrrs x18, fflags, x0
fence.i
li x19, -1 # SDModel boundary_value: integer boundary operand
sll x15, x19, x20
fence.i
fmul.d f19, f19, f18, dyn
csrrs x13, fflags, x0
fence.tso
c.li x18, 7
fminm.d f15, f17, f16
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1817773352 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 482922186 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f19, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
minu x16, x14, x18
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x16, x16
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x15, x19
froundnx.d f17, f18, dyn
csrrs x17, fflags, x0
li x12, 2415919070
c.lw x14, 8(x12)
feq.d x14, f13, f17
csrrs x18, fflags, x0
binv x20, x20, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f16, f19, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmul.d f13, f16, f13, rmm
csrrs x13, fflags, x0
c.addiw x17, -30
fli.d f18, 0x1.0p-15
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f20, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.d f17, f19, f20
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f20, f18, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.slli x17, 43
li x13, -1 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
fence.i
fence.tso
xor x18, x17, x13
li x17, 1 # SDModel boundary_value: integer boundary operand
srliw x15, x17, 5
xori x14, x15, -1290
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
subw x14, x20, x14
fence.i
c.subw x14, x14
li x9, 2415919067
flw f20, 11(x9)
csrrs x15, fflags, x0
fsgnjn.d f13, f14, f17
csrrs x14, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x14, x16, 26
fmin.s f14, f13, f16
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
xori x16, x16, -268
orc.b x18, x15
li x10, 2415919049
amomax.w.aqrl x20, x19, (x10)
subw x18, x20, x15
slliw x14, x16, 14
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x8)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x19, x20, (x9)
fmsub.s f14, f17, f17, f19, rmm
csrrs x14, fflags, x0
andi x14, x20, 49
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 1(x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -5552981700598576774 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -2346621158351415821 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f19, f16, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
cpopw x13, x13
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sub x14, x18, x13
li x8, 2415919067
amominu.d.aq x15, x15, (x8)
li x14, 0 # SDModel boundary_value: integer boundary operand
slli.uw x15, x14, 30
bclri x15, x17, 7
li x11, 2415919072
sb x17, 7(x11)
li x11, 2415919043
amomax.d x13, x13, (x11)
add.uw x20, x13, x17
li x11, 2415919056
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x14, x15, (x11)
subw x14, x20, x14
fleq.s x18, f19, f19
csrrs x13, fflags, x0
fcvt.s.lu f15, x13, rtz
csrrs x13, fflags, x0
fleq.s x19, f17, f20
csrrs x17, fflags, x0
fminm.s f15, f14, f20
csrrs x14, fflags, x0
li x12, 2415919047
sw x18, 9(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
minu x18, x13, x17
li x20, 0 # SDModel boundary_value: integer boundary operand
xori x18, x20, -1070
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x13, x18, 1281
li x14, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x14
csrrs x16, fflags, x0
fli.d f19, 2.0
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.w.s x20, f20, rtz
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f18, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x13, x16, 505
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x17, x14, 29
li x13, 0 # SDModel boundary_value: integer boundary operand
binv x20, x13, x13
fmaxm.d f13, f13, f14
csrrs x13, fflags, x0
fcvt.d.w f19, x20
csrrs x15, fflags, x0
fsqrt.d f14, f18, dyn
csrrs x19, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x14, x18, x14
clzw x16, x16
zext.h x17, x18
li x11, 2415919036
lw x18, 0(x11)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x17, x17, 29
or x17, x17, x17
fence.i
li x9, 2415919060
li x16, 1 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x16, x14, (x9)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x20, x13, x15
fence.i
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 12(x12)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x16, x18, (x12)
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x14, x20
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srli x16, x15, 17
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x14, 15
fmin.s f15, f20, f14
csrrs x19, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x12)
li x19, 0 # SDModel boundary_value: integer boundary operand
mulhsu x13, x19, x15
froundnx.d f16, f18, dyn
csrrs x20, fflags, x0
fnmsub.d f18, f18, f19, f17, dyn
csrrs x17, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x19, x16, 1505
fcvt.d.w f19, x17
csrrs x17, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x18, dyn
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
mulh x18, x14, x15
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x19, x16, 1625
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f20, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919056
amomin.d.rl x20, x15, (x10)
sll x14, x16, x18
fnmadd.d f13, f17, f15, f15, dyn
csrrs x18, fflags, x0
fmv.w.x f13, x19
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
bseti x13, x13, 53
li x12, 2415919045
amoxor.w.aq x18, x17, (x12)
c.lui x17, 0x19
sext.b x20, x19
li x12, 2415919047
sd x13, 8(x12)
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x20, dyn
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x13
csrrs x17, fflags, x0
fleq.d x20, f18, f13
csrrs x13, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x20, rne
csrrs x16, fflags, x0
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x20, x17
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x14, x16, x13
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x16, x14
fcvt.lu.d x15, f20, rmm
csrrs x18, fflags, x0
fsgnjn.s f17, f19, f19
csrrs x14, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x18, x18, 20
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x13, x13
li x8, 2415919055
amoor.w.rl x20, x14, (x8)
addw x15, x14, x15
li x12, 2415919062
fld f14, 0(x12)
csrrs x18, fflags, x0
li x8, 2415919045
amoand.d.aqrl x18, x20, (x8)
li x18, -1 # SDModel boundary_value: integer boundary operand
and x19, x18, x13
fli.d f18, 256.0
csrrs x14, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 16(x10)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x13, x18, x19
fle.s x17, f17, f20
csrrs x14, fflags, x0
li x9, 2415919032
amoadd.w.aq x16, x14, (x9)
fmax.d f18, f20, f18
csrrs x14, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x18, x18, x15
fmsub.d f13, f15, f15, f15, rdn
csrrs x13, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
ctz x16, x18
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x17, x18, (x9)
fsqrt.s f14, f16, dyn
csrrs x20, fflags, x0
fmaxm.s f17, f15, f15
csrrs x13, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
maxu x20, x20, x18
li x20, -1 # SDModel boundary_value: integer boundary operand
c.slli x20, 20
li x14, 0 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x18, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x18, x20
li x14, -1 # SDModel boundary_value: integer boundary operand
c.or x13, x14
remuw x14, x20, x16
li x11, 2415919042
amominu.d.rl x16, x16, (x11)
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fnmsub.d f15, f14, f17, f19, rne
csrrs x13, fflags, x0
c.nop
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x14, -5
sext.h x20, x20
csrrwi x13, cycle, 8
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x13, x20, (x11)
li x19, 0 # SDModel boundary_value: integer boundary operand
c.mv x18, x19
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f15, f16, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 3(x9)
csrrs x15, fflags, x0
mulw x20, x16, x17
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x13, x13, 12
li x8, 2415919034
lw x20, 10(x8)
mulhu x16, x16, x20
fle.d x17, f20, f16
csrrs x16, fflags, x0
li x12, 2415919032
lh x15, 12(x12)
fsgnj.s f19, f18, f18
csrrs x13, fflags, x0
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x20, x16
li x2, 2415919071
c.ldsp x17, 8(sp)
fcvt.d.s f16, f14
csrrs x13, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x18, x19
max x15, x14, x18
fence.i
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x15
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f15, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsub.d f16, f18, f13, rtz
csrrs x20, fflags, x0
divu x17, x19, x19
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 0(x9)
li x12, 2415919058
flw f19, 0(x12)
csrrs x19, fflags, x0
li x2, 2415919056
c.sdsp x16, 16(sp)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x13, x14
fmaxm.d f13, f17, f16
csrrs x20, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x15, x16
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x19, x18, (x11)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
bclr x18, x15, x15
remuw x13, x14, x15
li x10, 2415919055
lbu x15, 11(x10)
fmv.x.d x16, f13
csrrs x14, fflags, x0
li x9, 2415919054
c.ld x15, 8(x9)
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
mulhsu x16, x14, x18
sh1add.uw x15, x16, x13
li x2, 2415919039
c.ldsp x17, 8(sp)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x13, 25
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.aq x15, x18, (x9)
li x8, 2415919066
amoswap.d.rl x19, x20, (x8)
c.ebreak
divw x17, x18, x18
cpop x14, x15
divu x16, x13, x13
fence.tso
fmin.s f18, f15, f15
csrrs x19, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x16, x13, (x10)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srli x16, x17, 34
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x14, x15, 27
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f13, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 10(x8)
fence.i
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 10(x10)
slt x19, x14, x15
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x17, x16, x20
li x8, 2415919040
c.ld x14, 0(x8)
fclass.d x19, f16
csrrs x15, fflags, x0
subw x14, x15, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f20, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.rl x15, x18, (x11)
li x16, 0 # SDModel boundary_value: integer boundary operand
srliw x20, x16, 29
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x13, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
bseti x13, x15, 37
c.li x19, 29
binv x19, x19, x16
fleq.s x14, f18, f14
csrrs x19, fflags, x0
ctz x18, x14
mulw x17, x14, x20
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x13, 59
c.and x14, x15
zext.h x15, x14
fence.i
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x17, x13, (x11)
ctz x16, x16
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
sh3add x19, x13, x18
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x20, x20, x13
fltq.s x15, f14, f13
csrrs x14, fflags, x0
c.li x13, 29
fence.i
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
minu x16, x14, x16
li x8, 2415919066
c.sd x15, 0(x8)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x16, x19, 49
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x19, 12(x11)
and x19, x14, x16
div x17, x15, x16
fence.tso
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 0(x12)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x18, x18, 48
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x14, 9(x12)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x18, 47
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x10)
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x8)
fcvt.w.d x14, f17, rtz
csrrs x20, fflags, x0
csrrsi x13, time, 25
li x14, 1 # SDModel boundary_value: integer boundary operand
c.and x15, x14
fmaxm.s f20, f19, f19
csrrs x15, fflags, x0
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x19, x13
c.and x15, x15
li x12, 2415919032
amoor.d.aq x15, x19, (x12)
bext x14, x16, x13
fcvt.s.l f15, x18, rdn
csrrs x19, fflags, x0
fmin.s f13, f18, f20
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
srai x20, x15, 62
li x12, 2415919048
amomin.w.rl x17, x18, (x12)
fnmadd.s f18, f15, f15, f14, rtz
csrrs x20, fflags, x0
fdiv.d f14, f16, f20, rup
csrrs x18, fflags, x0
li x8, 2415919032
sd x16, 2(x8)
fmin.d f18, f20, f15
csrrs x15, fflags, x0
fsgnjn.s f15, f19, f20
csrrs x19, fflags, x0
li x12, 2415919038
amomaxu.w.aqrl x20, x16, (x12)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x20, x17, x13
remw x16, x13, x15
fsgnj.s f13, f17, f20
csrrs x20, fflags, x0
c.and x14, x13
li x8, 2415919057
amoswap.w.rl x20, x14, (x8)
mulw x19, x18, x16
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binv x15, x13, x15
fmax.s f14, f18, f19
csrrs x15, fflags, x0
fcvt.d.wu f20, x20
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
srliw x20, x16, 5
fleq.s x20, f19, f18
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x13, x14, x15
c.addi16sp sp, 16
div x16, x20, x19
or x16, x19, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f17, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
feq.d x14, f19, f20
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.s f20, f17, f17
csrrs x15, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
clzw x18, x19
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x15, x13, x14
fmin.s f17, f16, f17
csrrs x15, fflags, x0
fli.d f19, 32768.0
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f15, f16, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x14, x19, x15
li x10, 2415919054
amomin.d.aq x14, x20, (x10)
clz x20, x16
sext.b x15, x13
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x18, x17, 0
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 9(x11)
fmv.d.x f20, x19
csrrs x17, fflags, x0
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x13, x20
fmaxm.s f20, f15, f17
csrrs x15, fflags, x0
fnmadd.s f18, f14, f19, f15, dyn
csrrs x20, fflags, x0
fle.s x19, f15, f16
csrrs x13, fflags, x0
li x8, 2415919046
sh x20, 0(x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f18, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4176905369 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1773662257 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f18, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x13, x20
feq.d x14, f16, f18
csrrs x17, fflags, x0
fltq.d x13, f18, f13
csrrs x13, fflags, x0
srai x18, x13, 59
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
min x20, x15, x16
li x18, -1 # SDModel boundary_value: integer boundary operand
binvi x17, x18, 61
slli.uw x13, x18, 19
fsgnjn.s f16, f14, f14
csrrs x15, fflags, x0
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x19, x13, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f20, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnj.d f17, f18, f19
csrrs x20, fflags, x0
c.subw x15, x13
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x15, x17, x18
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x19, x20, (x12)
li x18, -1 # SDModel boundary_value: integer boundary operand
sll x14, x18, x13
fmax.d f19, f13, f16
csrrs x19, fflags, x0
bext x17, x15, x15
li x12, 2415919043
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x18, x13, (x12)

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