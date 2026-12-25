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
li x13, 0xf92d243796033ab8
li x14, 0x27d787087dfd6362
li x15, 0x6748a62854b2ebb
li x16, 0xe725512eceebb93b
li x17, 0x81c817b313920e98
li x18, 0x47bdbcc085e57216
li x19, 0x4ae0b7d37602f39e
li x20, 0x9193099f955a4d8e
li x8, 0xbfc2ba3893aa826d
fmv.d.x f13, x8
li x8, 0xf301a8c4147b4a3b
fmv.d.x f14, x8
li x8, 0x2abecafbb45bec18
fmv.d.x f15, x8
li x8, 0xff50519b9ae848fe
fmv.d.x f16, x8
li x8, 0x9b7f592dfd7f87d6
fmv.d.x f17, x8
li x8, 0xbe75412e78342866
fmv.d.x f18, x8
li x8, 0xee476f2f9a094151
fmv.d.x f19, x8
li x8, 0xac6847bb33de4c81
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x9330838614fca1fa
sd x10, 0(x9)
li x10, 0x897d492f4e4ce186
sd x10, 8(x9)
li x10, 0xcefb7e318b4fda8e
sd x10, 16(x9)
li x10, 0xe0fcae4976879520
sd x10, 24(x9)
li x10, 0xdb085addd99af336
sd x10, 32(x9)
li x10, 0xec26d22fee650225
sd x10, 40(x9)
li x10, 0x6791a8a5a0248c9
sd x10, 48(x9)
li x10, 0x358c565c4a04d0e4
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x18, x16, (x11)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
ctzw x13, x19
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x13, 6(x10)
li x20, -1 # SDModel boundary_value: integer boundary operand
slli.uw x17, x20, 4
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x19, x13, (x10)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.aq x18, x13, (x9)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x19, x17, (x8)
li x16, 0 # SDModel boundary_value: integer boundary operand
clz x19, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f18, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f18, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x17, x15, x14
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x20, x14, 44
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x18
csrrs x20, fflags, x0
fence.i
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 9(x12)
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x14, x13, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f18, f15, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x20, x14, x18
c.ebreak
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f17, f18, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x18, x18, (x8)
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 6(x9)
csrrs x18, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
sh1add x20, x18, x14
li x19, 1 # SDModel boundary_value: integer boundary operand
sltu x18, x19, x14
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 16(x8)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x16, x14
li x15, 0 # SDModel boundary_value: integer boundary operand
c.slli x15, 63
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f15, f13, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
addw x20, x18, x20
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x14, x16, x18
fdiv.d f14, f18, f18, rmm
csrrs x16, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
ori x18, x17, 1371
fle.d x18, f16, f16
csrrs x14, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x15
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f19, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.ebreak
li x19, -1 # SDModel boundary_value: integer boundary operand
slti x16, x19, -1605
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x20, x13, (x9)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x16, x18, x13
li x18, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x18, x16
fsub.s f19, f16, f16, rdn
csrrs x20, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x13, x14, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f13, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x13, x17, -1047
li x17, 0 # SDModel boundary_value: integer boundary operand
c.slli x17, 33
fli.d f19, 8.0
csrrs x20, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 8(x8)
li x15, 1 # SDModel boundary_value: integer boundary operand
clzw x19, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f20, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x18, x19, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x19, dyn
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f13, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -1783244561313928275 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 891996373475198152 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f14, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmaxm.d f17, f13, f16
csrrs x18, fflags, x0
fli.s f17, 0.75
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x18, x15, (x10)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x14, x19, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f17, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x20, x20, -188
li x10, 2415919048
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x16, x14, (x10)
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 11(x12)
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f17, 15(x10)
csrrs x13, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
addw x13, x16, x15
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x20, 12(x12)
li x17, 0 # SDModel boundary_value: integer boundary operand
or x14, x17, x19
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x9)
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 10(x8)
csrrs x15, fflags, x0
fadd.d f16, f15, f15, rne
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x15, x18, x14
fli.s f17, 2.5
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x15, x19, (x10)
fsgnjx.s f17, f20, f20
csrrs x14, fflags, x0
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 1(x8)
li x19, 1 # SDModel boundary_value: integer boundary operand
sltu x17, x19, x15
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w x17, x16, (x8)
li x17, 1 # SDModel boundary_value: integer boundary operand
minu x17, x17, x15
li x13, 0 # SDModel boundary_value: integer boundary operand
addiw x16, x13, -170
c.lui x14, 0x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f16, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence o, w
fminm.d f18, f14, f16
csrrs x13, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x18, rmm
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f19, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f19, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f20, f14, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x15, x14, x16
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x13, dyn
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpop x16, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f13, f16, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f19, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 12(x10)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clzw x17, x14
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 4(x8)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x20, x18, -1929
c.li x14, 0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f15, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f20, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnj.s f13, f15, f15
csrrs x16, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x17, x17
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x17, x19, (x8)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x13, x20, x20
li x17, 0 # SDModel boundary_value: integer boundary operand
addiw x17, x17, -295
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
xor x20, x15, x15
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 8(x12)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x18, x20, 5
c.ebreak
fleq.s x19, f14, f16
csrrs x14, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x19, rne
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
and x15, x13, x20
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x19, x13, x18
c.li x14, -3
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f17, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 12(sp)
fltq.s x17, f17, f17
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f17, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
lui x18, 638976
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x16, x14, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f13, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f18, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x18
csrrs x14, fflags, x0
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x17, 2(x11)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x15, x17
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x18, x19, (x8)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
slli x18, x13, 63
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x18, x19
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
ori x16, x15, 1638
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f20, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fltq.d x20, f17, f20
csrrs x14, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x19, x15, x18
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x18
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
slliw x13, x15, 20
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x13
csrrs x19, fflags, x0
fence irw, ow
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f20, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.li x16, -19
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x18, x20
li x19, -1 # SDModel boundary_value: integer boundary operand
add x15, x19, x15
csrrci x13, cycle, 16
li x18, -1 # SDModel boundary_value: integer boundary operand
slliw x14, x18, 0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f13, f17, f14, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x17, x17, 956
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f15, f18, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
lui x17, 1044480
c.nop
li x13, -1 # SDModel boundary_value: integer boundary operand
sra x18, x13, x16
fence.i
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x16, x16, x19
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x15, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f17, f14, f16, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x16, x20, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x20
csrrs x13, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x18, x20, (x9)
fence.i
c.li x18, -10
li x13, 1 # SDModel boundary_value: integer boundary operand
and x15, x13, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f17, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x20, x15, x19
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x13, 4
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w x14, x17, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f18, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x16, x20, (x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f19, f17, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 3990118927 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3114537656 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f13, f16, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.li x16, 16
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x13, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f16, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x17, x20, x20
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 8(x9)
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x19, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 567583449 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f19, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x20, x16
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x13, x14, x14
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x15, x20, (x12)
lui x15, 516096
li x15, -1 # SDModel boundary_value: integer boundary operand
sra x15, x15, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f17, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.or x13, x13
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x19, x13, 12
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f15, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f17, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x19, x15
li x19, 1 # SDModel boundary_value: integer boundary operand
bclri x17, x19, 23
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 7(x8)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f17, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x13
csrrs x14, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
mulh x15, x15, x13
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srai x13, 9
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 10(x10)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
bset x17, x17, x15
li x19, -1 # SDModel boundary_value: integer boundary operand
sext.h x14, x19
li x17, 1 # SDModel boundary_value: integer boundary operand
clzw x17, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f20, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
bclr x15, x14, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f19, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmax.d f17, f16, f16
csrrs x19, fflags, x0
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f16, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
bext x20, x20, x18
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
xori x18, x17, 242
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f18, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x15, x19, 292
csrrsi x14, dcsr, 6
li x13, -1 # SDModel boundary_value: integer boundary operand
minu x13, x13, x19
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
max x13, x16, x16
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x13, x19, 3
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f15, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 63
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrw x19, fcsr, x15
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 8(x11)
li x18, 0 # SDModel boundary_value: integer boundary operand
mulw x18, x18, x14
fadd.s f15, f13, f13, rmm
csrrs x16, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 16(x11)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x18, x20, -845
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x16, 8(sp)
fmaxm.d f17, f16, f18
csrrs x18, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
bexti x17, x19, 28
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x17, x18, x16
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x18, x15, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x15
csrrs x18, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x13, x15, 18
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x18, x13
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x13, x19
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x14, x16, 7
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x14, x16
li x20, 0 # SDModel boundary_value: integer boundary operand
zext.h x13, x20
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
srl x14, x14, x20
li x14, 1 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x20, 1 # SDModel boundary_value: integer boundary operand
bext x15, x20, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x14, rup
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x20, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f13, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x14, 26
fence.tso
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x19, x13, (x10)
li x20, 1 # SDModel boundary_value: integer boundary operand
sub x13, x20, x19
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 3(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x16, x13
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x20, dyn
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f14, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
srl x14, x16, x17
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x16, x17
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x13, x16, x20
li x16, -1 # SDModel boundary_value: integer boundary operand
min x20, x16, x13
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x13, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f16, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
xori x13, x15, -59
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x20, 4(x8)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x13, x14, 985
li x14, -1 # SDModel boundary_value: integer boundary operand
add x19, x14, x14
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x12)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 0(x8)
fmul.s f16, f16, f16, rne
csrrs x20, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x17, x18, x17
fli.d f14, inf
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
binv x18, x13, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f17, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f14, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
bset x18, x17, x18
fmul.s f20, f17, f17, rtz
csrrs x17, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 4(sp)
csrrci x17, fcsr, 22
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 5(x8)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x18
csrrs x15, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
minu x18, x17, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
add x14, x16, x15
fence rw, irw
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x17, x20
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x19, x18, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x15, x16, (x11)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f13, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x18, 3(x10)
fmaxm.s f16, f13, f13
csrrs x20, fflags, x0
fminm.s f20, f16, f16
csrrs x18, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
cpop x16, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f17, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fleq.d x13, f18, f19
csrrs x18, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x14, x18, -1164
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x17, rtz
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 16(sp)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x15
csrrs x14, fflags, x0
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f18, 8(x11)
csrrs x19, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
bclri x16, x15, 51
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f15, f13, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
slli.uw x14, x16, 29
li x13, -1 # SDModel boundary_value: integer boundary operand
maxu x14, x13, x13
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x19
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919056
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x18, x13, (x10)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x14, x19, (x8)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x15, -22
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x15, x19, x20
fminm.d f19, f15, f13
csrrs x14, fflags, x0
c.nop
li x12, 2415919040
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x14, x16, (x12)
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x19, 5(x9)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x14, x17
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x19, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.s f14, f19, f20
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x20, x15, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x20, x19, 56
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x14, x18
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x16
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x19, x15, 1650
fleq.s x18, f16, f18
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f20, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sh1add x20, x16, x20
li x12, 2415919043
li x19, 1 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x19, x17, (x12)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x17, rtz
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f15, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
bclri x15, x15, 32
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 16(x9)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x18, x16, x13
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x16, 13(x10)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x18, x17, (x10)
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 4(x12)
csrrs x19, fflags, x0
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x20, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f15, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 7(x12)
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x15, x14, x15
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x13, 61
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f20, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f13, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fli.d f17, 0.75
csrrs x18, fflags, x0
c.ebreak
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x13, 1 # SDModel boundary_value: integer boundary operand
bseti x13, x13, 22
fence.i
fltq.s x17, f16, f18
csrrs x14, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sllw x19, x17, x19
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x15, x17, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x17, x17
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f17, f20, f15, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x17, x18
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x14, x17, x13
li x19, 1 # SDModel boundary_value: integer boundary operand
c.slli x19, 61
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f16, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
slt x19, x17, x18
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x13, 12(x8)
fleq.s x16, f18, f17
csrrs x14, fflags, x0
fli.d f13, 0.3125
csrrs x17, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x14, x14, (x8)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x15, 27
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x15, x14
csrrci x18, mcause, 13
lui x15, 798720
fsgnjx.d f18, f20, f20
csrrs x20, fflags, x0
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 8(x10)
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x18, 28
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f16, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x16, x17, 1
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srai x13, 10
li x17, -1 # SDModel boundary_value: integer boundary operand
binv x20, x17, x16
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
fmadd.s f19, f17, f15, f15, rne
csrrs x15, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x19, x17, x14
fence.i
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x13, x19, 27
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x13, -13
li x15, 1 # SDModel boundary_value: integer boundary operand
cpopw x15, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
or x17, x15, x16
lui x20, 610304
li x15, 1 # SDModel boundary_value: integer boundary operand
clzw x13, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x18, x15, (x10)
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x15, 13(x11)
c.ebreak
li x13, -1 # SDModel boundary_value: integer boundary operand
slliw x17, x13, 3
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x13, x17, (x9)
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 14(x11)
li x13, 1 # SDModel boundary_value: integer boundary operand
clzw x13, x13
fleq.s x15, f16, f17
csrrs x20, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
mulhsu x16, x19, x17
fence.i
fnmsub.d f14, f20, f14, f14, dyn
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x13, x18, (x12)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 16(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f20, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.lui x14, 0x11
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f16, f18, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
and x17, x13, x13
li x15, 1 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f16, f17, f19, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f20, f16, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 13(x12)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x19, 46
li x13, 1 # SDModel boundary_value: integer boundary operand
clz x14, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f20, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x15, x14
li x19, 0 # SDModel boundary_value: integer boundary operand
sext.h x19, x19
fleq.s x14, f16, f14
csrrs x17, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addiw x13, 2
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f19, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4024458837 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1740634693 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f15, f18, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x18, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 0(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -8792585421822830972 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f13, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
addi x16, x15, 179
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x18, x13, x18
fltq.d x20, f16, f14
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -964152595210000694
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x13, mscratch, x13
li x9, 2415919053
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x17, x17, (x9)
li x15, 0 # SDModel boundary_value: integer boundary operand
mulhu x16, x15, x19
li x20, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x20
csrrs x20, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x18, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f17, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x14, x17
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x20, x20, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f13, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x16, -1 # SDModel boundary_value: integer boundary operand
sra x17, x16, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f18, f20, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
mulw x18, x15, x17
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x20, x14
li x18, 0 # SDModel boundary_value: integer boundary operand
srli x18, x18, 0
fnmadd.s f19, f18, f18, f13, rup
csrrs x16, fflags, x0
fence.i
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 12(x10)
li x15, 1 # SDModel boundary_value: integer boundary operand
sh1add x19, x15, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x13, x20, (x8)
li x12, 2415919041
li x20, 0 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x20, x19, (x12)
li x13, -1 # SDModel boundary_value: integer boundary operand
c.andi x13, 20
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f16, f14, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
li x16, 1 # SDModel boundary_value: integer boundary operand
srli x15, x16, 40
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f14, f17, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f14, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x14, x15
li x8, 2415919045
li x14, 0 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x14, x19, (x8)
fence.i
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x20, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f13, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f16, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x14, x13, (x12)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x18, x18
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x18, dyn
csrrs x19, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x18, x18, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f18, f16, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f14, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 5(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f20, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srli x14, x19, 36
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x20, x16
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x16, x16, (x8)
li x13, 1 # SDModel boundary_value: integer boundary operand
add x15, x13, x20
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x16, x14, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f16, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f14, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x15, 9(x10)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x13, x16, (x8)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctzw x20, x14
li x14, 1 # SDModel boundary_value: integer boundary operand
ctz x13, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x15, x13, x19
li x19, 1 # SDModel boundary_value: integer boundary operand
ori x18, x19, 1781
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f19, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x17, rne
csrrs x18, fflags, x0
fltq.d x20, f14, f16
csrrs x20, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f16, f19, f18, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f17, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x19, x20, 37
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f13, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 8(x9)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x17, x13, x18
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x13, x20, 448
fltq.d x15, f17, f19
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x16, x19, (x10)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x18, x18, -1177
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f20, 6(x12)
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
bclr x16, x14, x13
li x17, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x17, x18
fence.i
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.aq x17, x13, (x8)
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 4(x12)
li x17, -1 # SDModel boundary_value: integer boundary operand
xor x15, x17, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrsi x18, mscratch, 17
li x17, 0 # SDModel boundary_value: integer boundary operand
mulh x19, x17, x19
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 0(sp)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x19, x14, x17
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x19, 0 # SDModel boundary_value: integer boundary operand
addw x16, x19, x16
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x19, rup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f15, f16, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x14, x17, x16
li x20, -1 # SDModel boundary_value: integer boundary operand
sh2add x16, x20, x15
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x17, x15, (x10)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x20, x15, x16
li x12, 2415919033
li x17, 0 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x17, x20, (x12)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x18, x15, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f20, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f20, f15, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.aq x15, x17, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f17, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x17, 9(x11)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x15, x16, x18
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
addw x14, x17, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f14, f20, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f16, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x13, x15, (x8)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x16, x14
li x15, -1 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x13, x18, 15
fmaxm.d f20, f15, f13
csrrs x13, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d x15, x16, (x8)
li x19, -1 # SDModel boundary_value: integer boundary operand
sra x18, x19, x15
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x18, x18, (x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f18, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x20, x20, (x10)
li x19, 0 # SDModel boundary_value: integer boundary operand
c.slli x19, 26
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x19, x19, x14
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x20, x13
li x17, -1 # SDModel boundary_value: integer boundary operand
bclr x18, x17, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f17, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x14
csrrs x20, fflags, x0
fence.i
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x19, x18
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x13, x13, x18
li x20, -1 # SDModel boundary_value: integer boundary operand
bset x16, x20, x15
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x19, x15, (x10)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f20, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x16, x18, -1203
flt.s x16, f17, f17
csrrs x19, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f17, 8(x8)
csrrs x17, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x19, x13, x15
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 12(sp)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x15, x15, x13
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x18, x14
li x16, -1 # SDModel boundary_value: integer boundary operand
slli.uw x19, x16, 21
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f19, f15, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f14, 6(x11)
csrrs x16, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f18, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 10(x9)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x18, x14, 34
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f20, f15, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x19, x18
fsub.d f16, f19, f19, rup
csrrs x20, fflags, x0
fence r, o
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x18, x15, x15
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x16, x17, x17
fminm.d f14, f16, f14
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
binv x19, x17, x19
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x14, x20, (x8)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.add x18, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f14, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x20, x18, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f13, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x14, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f18, f20, f15, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhsu x13, x13, x15
li x19, 1 # SDModel boundary_value: integer boundary operand
c.mv x16, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f19, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f18, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f16, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x17, 0 # SDModel boundary_value: integer boundary operand
sext.h x16, x17
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x13, x13
fminm.d f19, f16, f16
csrrs x19, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
bclri x16, x19, 12
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 1(x11)
fence orw, iow
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x14, 16(sp)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x20, x14
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x15, 9(x9)
li x20, 0 # SDModel boundary_value: integer boundary operand
mul x15, x20, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919064
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x16, x17, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f19, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f17, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x13, x15, x14
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x18, x16, 30
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x19, x19, (x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f17, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
maxu x15, x15, x14
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x20, x19, (x8)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x13, x13
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srli x15, 12
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x15, x15, (x11)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x19, x16, (x9)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srl x17, x19, x20
li x10, 2415919064
li x13, -1 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x13, x13, (x10)
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x17, 5(x12)
li x16, -1 # SDModel boundary_value: integer boundary operand
sllw x16, x16, x19
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.rl x14, x19, (x8)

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