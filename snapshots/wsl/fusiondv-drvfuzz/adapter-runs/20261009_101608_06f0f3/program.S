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
li x13, 0x9b3ac7a7681323b7
li x14, 0x49fbf98f27392ee
li x15, 0xe9bc284af55b8ddb
li x16, 0x3c0bc1cedfd5e772
li x17, 0xbe6ba26deb965d68
li x18, 0x533b4002e54cc01d
li x19, 0xfad3bf9a6f7dd334
li x20, 0x2dc95977e6972ccf
li x8, 0x4a537fed426d77dc
fmv.d.x f13, x8
li x8, 0x5a93331babfd3228
fmv.d.x f14, x8
li x8, 0x438bc829cf9b29b6
fmv.d.x f15, x8
li x8, 0xefe615c160a3ff1f
fmv.d.x f16, x8
li x8, 0xdbf0b2a9d9b2835f
fmv.d.x f17, x8
li x8, 0xb657118b93bd714
fmv.d.x f18, x8
li x8, 0x4828531b1bbce6e6
fmv.d.x f19, x8
li x8, 0x6c3a2d1c937dfe72
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xcc3e0fd7331a2bfa
sd x10, 0(x9)
li x10, 0x5174bc74a1b01939
sd x10, 8(x9)
li x10, 0x5b90aa6c7c4b4648
sd x10, 16(x9)
li x10, 0xedf68777f7f4a2de
sd x10, 24(x9)
li x10, 0x235d2caa9ec6b8c1
sd x10, 32(x9)
li x10, 0x49603eb758c5ac19
sd x10, 40(x9)
li x10, 0x6296fe388e9311fc
sd x10, 48(x9)
li x10, 0x37aea411a419515
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x14, x18
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x17, x17, x20
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x17, x19
and x18, x18, x17
fsqrt.s f19, f19, rup
csrrs x15, fflags, x0
fmadd.d f16, f14, f16, f16, rne
csrrs x15, fflags, x0
fence.i
li x12, 2415919070
sb x16, 9(x12)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sll x15, x14, x17
fsgnjn.s f16, f16, f20
csrrs x18, fflags, x0
li x9, 2415919042
c.sw x14, 0(x9)
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x19, x13, x15
fnmadd.d f15, f15, f20, f17, rdn
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.d.l f20, x18, dyn
csrrs x18, fflags, x0
or x20, x14, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f16, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919040
lhu x19, 4(x12)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x17, x18, (x10)
fmul.d f18, f15, f20, rdn
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
sltu x20, x13, x20
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x19, x20, x16
slli x17, x15, 50
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x16, x15, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
bclri x15, x13, 47
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.aq x14, x16, (x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f19, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f20, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
srl x19, x13, x18
max x16, x14, x16
c.srli x13, 62
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x14, dyn
csrrs x17, fflags, x0
remu x15, x14, x18
and x13, x15, x18
sltiu x20, x13, -1124
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 4(x10)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
minu x19, x14, x15
addi x16, x19, 1652
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x18, x18, x16
li x20, -1 # SDModel boundary_value: integer boundary operand
xori x20, x20, 900
fmax.d f16, f15, f16
csrrs x18, fflags, x0
fcvt.d.l f16, x20, rne
csrrs x17, fflags, x0
c.andi x14, -28
c.srai x14, 34
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
sra x17, x14, x20
fmv.w.x f14, x16
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f20, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 16(x11)
csrrs x14, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x17, x16
fmadd.d f15, f17, f15, f15, rtz
csrrs x14, fflags, x0
li x8, 2415919071
amoxor.w.aqrl x14, x13, (x8)
fmsub.s f18, f19, f19, f19, rtz
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f14, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
bexti x14, x14, 23
fmv.w.x f14, x17
csrrs x19, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slt x13, x14, x20
fmadd.d f16, f15, f13, f14, rdn
csrrs x19, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
sh1add x13, x17, x15
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x13, x16, (x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
divuw x16, x18, x18
li x14, 0 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
div x16, x13, x13
fltq.d x19, f13, f17
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
cpop x17, x15
li x11, 2415919068
amoor.w.rl x15, x15, (x11)
li x8, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 2(x8)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f14, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fadd.s f16, f19, f16, dyn
csrrs x15, fflags, x0
fsgnjn.d f17, f16, f16
csrrs x17, fflags, x0
bset x15, x16, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f16, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
slli x14, x20, 9
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x14, x14, 36
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f19, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f15, f17, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919052
c.lwsp x13, 16(sp)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 0(x8)
li x2, 2415919040
c.sdsp x16, 8(sp)
fminm.d f15, f19, f19
csrrs x18, fflags, x0
mulhsu x17, x17, x16
li x8, 2415919068
amomaxu.w.rl x19, x18, (x8)
fmul.d f19, f15, f15, dyn
csrrs x13, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x13, x16
li x13, 0 # SDModel boundary_value: integer boundary operand
c.mv x17, x13
ctzw x20, x18
fcvt.w.s x14, f16, dyn
csrrs x14, fflags, x0
sext.h x19, x16
fmv.d.x f15, x14
csrrs x18, fflags, x0
c.ebreak
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x14, x16
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
li x15, -1 # SDModel boundary_value: integer boundary operand
clz x20, x15
li x12, 2415919034
amominu.w.rl x14, x19, (x12)
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x14, 4(x9)
sltiu x14, x19, -377
or x19, x18, x15
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x17, x15, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.li x18, -8
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x17, x19, -1281
li x11, 2415919050
lb x20, 7(x11)
fminm.d f15, f13, f17
csrrs x14, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sraw x20, x17, x16
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x15, x19, (x8)
fli.d f14, 16.0
csrrs x17, fflags, x0
sltiu x15, x16, 1152
li x8, 2415919058
amomax.d x19, x16, (x8)
fsgnjx.s f15, f17, f15
csrrs x18, fflags, x0
clz x20, x13
fsqrt.d f20, f16, rdn
csrrs x19, fflags, x0
fence.i
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x15, x16, x14
li x16, -1 # SDModel boundary_value: integer boundary operand
maxu x20, x16, x17
li x9, 2415919060
amoand.w x16, x17, (x9)
or x18, x15, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f20, f13, f15, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
cpopw x13, x19
fnmadd.d f18, f19, f17, f13, dyn
csrrs x16, fflags, x0
fnmsub.s f13, f16, f17, f13, rup
csrrs x16, fflags, x0
li x9, 2415919063
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x14, x15, (x9)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
xor x20, x19, x18
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f18, f13, f15, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919063
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x19, x13, (x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f16, f15, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
bexti x14, x17, 35
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f15, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f14, f20, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
sra x16, x15, x18
clz x18, x20
li x15, -317549313520873803
li x15, 1 # SDModel boundary_value: integer boundary operand
csrrc x14, mtval2, x15
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x18, x18, x14
li x12, 2415919041
lbu x14, 10(x12)
li x15, 1 # SDModel boundary_value: integer boundary operand
bclr x16, x15, x14
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x12, 2415919053
fsw f15, 9(x12)
csrrs x14, fflags, x0
sh3add.uw x15, x16, x15
li x14, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x14, x19
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x14, x13, -758
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sra x16, x13, x17
li x9, 2415919068
li x16, -1 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x16, x14, (x9)
fcvt.d.s f19, f17
csrrs x13, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
bset x19, x16, x13
fsgnjx.s f17, f13, f16
csrrs x14, fflags, x0
fcvt.s.w f17, x17, rtz
csrrs x19, fflags, x0
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x18, x17
sh3add x15, x20, x16
and x16, x13, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f20, f17, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x18, x20, (x11)
fadd.s f16, f14, f13, rdn
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x16, x14, x19
sra x15, x17, x19
li x15, -1 # SDModel boundary_value: integer boundary operand
c.mv x14, x15
clzw x19, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f16, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmadd.s f16, f18, f17, f13, dyn
csrrs x18, fflags, x0
fsgnjx.d f20, f17, f17
csrrs x20, fflags, x0
fcvt.d.s f18, f20
csrrs x17, fflags, x0
c.nop
csrrwi x18, dcsr, 17
sra x15, x19, x19
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x14
csrrs x17, fflags, x0
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 15(x9)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x13, x18, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
bexti x13, x14, 17
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x19
csrrs x16, fflags, x0
fence or, i
div x18, x20, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x15, 27
bset x13, x17, x14
fcvt.lu.s x19, f17, rup
csrrs x18, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binvi x18, x18, 9
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 16(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f14, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence ow, ir
fnmsub.s f14, f19, f13, f17, rmm
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmul.d f14, f14, f17, dyn
csrrs x19, fflags, x0
c.li x20, 3
add x20, x17, x20
fsub.d f17, f16, f13, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f16, f18, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fcvt.w.s x15, f13, rmm
csrrs x17, fflags, x0
bseti x16, x13, 17
fdiv.d f15, f18, f15, rup
csrrs x16, fflags, x0
fmax.d f20, f15, f19
csrrs x14, fflags, x0
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x19, 3(x10)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x16, x20, (x10)
fcvt.s.l f15, x17, rup
csrrs x14, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x15, x14, x13
fcvt.l.d x20, f14, rmm
csrrs x18, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x19, x15, x16
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x14, 2(x8)
sra x20, x19, x16
li x9, 2415919037
amomax.w x17, x13, (x9)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x13, x17, (x12)
fcvt.lu.d x14, f15, rdn
csrrs x20, fflags, x0
fnmsub.d f17, f18, f13, f13, rtz
csrrs x20, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x17, x15
sext.b x17, x14
fclass.s x18, f16
csrrs x20, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x15, x14, x19
fsqrt.d f19, f16, rdn
csrrs x18, fflags, x0
froundnx.s f19, f15, rmm
csrrs x15, fflags, x0
sh2add x13, x20, x20
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x14, x15, x15
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x20, x15, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f16, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmin.s f20, f17, f20
csrrs x17, fflags, x0
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x16, 7(x11)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x19, x17, (x9)
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x19, 13(x10)
li x17, 0 # SDModel boundary_value: integer boundary operand
slliw x16, x17, 7
li x12, 2415919048
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x14, x16, (x12)
ctz x19, x18
c.andi x14, 11
fence.i
c.and x13, x15
mulh x18, x15, x16
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 4(sp)
fnmadd.s f15, f14, f14, f17, rne
csrrs x19, fflags, x0
li x9, 2415919048
amoxor.w x16, x14, (x9)
sh2add x14, x20, x20
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 0(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f16, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f13, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x13, x13, (x9)
sllw x19, x20, x16
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x15, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f17, f15, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
bset x16, x14, x19
slt x18, x19, x17
c.mv x13, x13
fle.s x19, f15, f17
csrrs x15, fflags, x0
sra x13, x13, x16
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x13, x15, x19
li x16, -1 # SDModel boundary_value: integer boundary operand
slli.uw x13, x16, 37
srli x15, x14, 25
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f20, 14(x12)
csrrs x20, fflags, x0
sub x13, x13, x14
bclri x16, x15, 3
fleq.s x19, f16, f17
csrrs x14, fflags, x0
fence.i
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x13, x15
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 16(sp)
fadd.s f15, f15, f16, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f18, f16, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919040
amoadd.w.aqrl x13, x20, (x8)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x13, x17
li x14, 0 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
slti x19, x13, 1679
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x18, x17, x18
div x15, x17, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f18, f14, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x14, dyn
csrrs x19, fflags, x0
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x13, 15(x9)
fsgnjx.s f16, f16, f19
csrrs x16, fflags, x0
lui x19, 626688
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f16, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x16, rdn
csrrs x14, fflags, x0
sraw x14, x17, x14
minu x18, x13, x17
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x17, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x16, x20, (x8)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x16, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f18, f19, f14, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x13, x19, 62
c.add x17, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f17, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x13, x14
li x17, 1 # SDModel boundary_value: integer boundary operand
srl x14, x17, x16
fli.s f19, 1.5
csrrs x18, fflags, x0
feq.s x17, f15, f15
csrrs x17, fflags, x0
fence.i
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x19, x18, x14
srlw x14, x17, x17
c.lui x14, 0x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 133756314 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 3101482853 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f20, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnj.s f19, f13, f16
csrrs x17, fflags, x0
c.nop
li x12, 2415919051
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x19, x14, (x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f13, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f16, f13, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.add x19, x15
max x19, x19, x18
cpopw x17, x15
bexti x13, x15, 49
li x11, 2415919036
c.sd x14, 8(x11)
fsgnjn.d f15, f15, f13
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f16, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f15, f16, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919069
c.sw x13, 4(x10)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
li x12, 2415919065
c.sw x14, 8(x12)
sh3add x15, x14, x16
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x16, x20, x19
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x18, 7(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
mulh x14, x17, x18
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x13, 34
clz x14, x18
fence.i
fmv.x.d x15, f13
csrrs x19, fflags, x0
li x12, 2415919035
sd x20, 4(x12)
li x15, 1 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x20, 9(x8)
fadd.s f14, f14, f15, dyn
csrrs x18, fflags, x0
fence.i
li x19, 0 # SDModel boundary_value: integer boundary operand
subw x16, x19, x18
li x9, 2415919068
amominu.w x20, x17, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f17, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
mulhsu x15, x13, x13
fltq.d x14, f14, f16
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f17, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f13, f18, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fltq.s x14, f16, f13
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f15, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f20, f19, f20, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919033
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x19, x19, (x11)
bexti x13, x13, 62
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x20, x19, 39
bclri x16, x18, 58
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x18, x17
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f17, f20, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
addiw x16, x14, -256
mulhu x13, x17, x13
csrrwi x16, fflags, 18
c.nop
li x12, 2415919070
sh x18, 6(x12)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x17, -23
fround.d f17, f20, rtz
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f19, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mul x13, x15, x14
min x13, x16, x19
divu x19, x14, x16
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x20, rdn
csrrs x15, fflags, x0
fle.d x15, f18, f18
csrrs x19, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 16(sp)
fence.i
c.lui x20, 0x6
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f17, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
and x18, x15, x17
slliw x18, x18, 11
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 0(sp)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f20, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
slliw x19, x17, 15
sraiw x19, x20, 10
li x11, 2415919051
li x16, 1 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x16, x20, (x11)
fcvt.d.w f17, x18
csrrs x17, fflags, x0
fcvt.l.s x20, f15, rne
csrrs x16, fflags, x0
bseti x19, x18, 48
li x9, 2415919036
lb x14, 6(x9)
fcvt.s.w f16, x13, rtz
csrrs x19, fflags, x0
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x18, 8(x11)
fsgnjn.d f16, f20, f17
csrrs x19, fflags, x0
fence.i
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mul x20, x17, x17
binv x15, x16, x20
binv x15, x19, x17
c.andi x15, 10
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x15, x13, x14
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x16, x15
ctz x18, x14
li x12, 2415919049
fsd f14, 16(x12)
csrrs x16, fflags, x0
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 13(x8)
fsgnjx.s f17, f14, f13
csrrs x19, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x16, x19, (x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f18, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919059
amoand.d.aqrl x20, x13, (x9)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -4924848837767325798 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 458000134042230051 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f19, f20, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.tso
sh3add.uw x17, x19, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x14, x17, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
sll x19, x18, x20
srli x15, x19, 45
fsqrt.s f17, f14, rne
csrrs x14, fflags, x0
li x10, 2415919045
amoadd.w.rl x20, x17, (x10)
fcvt.lu.d x17, f15, dyn
csrrs x17, fflags, x0
divuw x14, x13, x19
mulw x14, x15, x17
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 16(sp)
li x11, 2415919050
amominu.w.aqrl x15, x17, (x11)
xori x19, x16, 1499
li x12, 2415919071
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x16, x13, (x12)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
add x13, x16, x20
fli.d f18, -1.0
csrrs x14, fflags, x0
fround.d f14, f15, rmm
csrrs x18, fflags, x0
fcvt.lu.s x19, f15, dyn
csrrs x15, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x9)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 16(sp)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.or x15, x14
li x10, 2415919068
li x15, -1 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x15, x19, (x10)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f14, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
cpopw x16, x20
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x18, x19, (x9)
fcvt.d.w f19, x20
csrrs x18, fflags, x0
li x9, 2415919032
lw x18, 7(x9)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 8(sp)
li x10, 2415919044
amoand.d.aqrl x14, x16, (x10)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x14, x15, x19
addw x19, x14, x19
mul x16, x16, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f13, f14, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.s.lu f19, x14, rne
csrrs x17, fflags, x0
fleq.d x19, f16, f15
csrrs x13, fflags, x0
c.sub x15, x15
slliw x15, x16, 5
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.aq x18, x19, (x11)
addi x19, x17, -515
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x18, x14, (x9)
fcvt.l.d x13, f13, dyn
csrrs x14, fflags, x0
fmaxm.s f19, f16, f17
csrrs x20, fflags, x0
clz x14, x16
li x12, 2415919070
amoswap.d.aqrl x16, x20, (x12)
li x15, -4947815378680176532
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x19, dscratch0, x15
fmax.d f17, f20, f14
csrrs x19, fflags, x0
fence.tso
li x8, 2415919050
amoxor.d x16, x13, (x8)
fround.d f14, f14, dyn
csrrs x13, fflags, x0
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f17, 13(x11)
csrrs x16, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x14, x17, -1470
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x14
csrrs x17, fflags, x0
remw x20, x16, x14
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x13, rne
csrrs x18, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x18, 56
fsgnjn.s f17, f20, f19
csrrs x13, fflags, x0
li x11, 2415919033
amoand.w.aqrl x18, x14, (x11)
remu x14, x20, x19
li x11, 2415919050
amominu.d.rl x14, x18, (x11)
ctz x15, x16
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x14, 7
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f18, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
slt x17, x13, x15
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x19, x19, (x10)
fcvt.d.w f15, x18
csrrs x19, fflags, x0
li x9, 2415919060
amomax.d x15, x15, (x9)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
addw x13, x20, x16
andi x18, x20, -948
li x10, 2415919045
flw f19, 15(x10)
csrrs x16, fflags, x0
fmax.s f14, f13, f19
csrrs x19, fflags, x0
fmul.d f18, f13, f14, dyn
csrrs x14, fflags, x0
froundnx.s f16, f18, dyn
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f15, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
zext.h x15, x15
fsgnjx.s f16, f14, f15
csrrs x18, fflags, x0
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x19, 10(x8)
remw x20, x15, x15
li x20, -1 # SDModel boundary_value: integer boundary operand
srlw x18, x20, x17
c.li x14, -3
li x12, 2415919061
lhu x14, 10(x12)
fleq.s x15, f16, f15
csrrs x15, fflags, x0
froundnx.s f14, f20, dyn
csrrs x20, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x19, dyn
csrrs x13, fflags, x0
fadd.d f19, f17, f13, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f16, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
srli x17, x19, 34
slt x15, x13, x15
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
slt x13, x13, x16
li x18, 1 # SDModel boundary_value: integer boundary operand
ctz x19, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f19, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsqrt.s f14, f19, rtz
csrrs x16, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x16
csrrs x14, fflags, x0
fcvtmod.w.d x19, f13, rtz
csrrs x13, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x18, x17, x16
c.lui x16, 0xffff3
fmsub.d f18, f19, f20, f14, rdn
csrrs x15, fflags, x0
fmadd.s f19, f16, f19, f19, dyn
csrrs x20, fflags, x0
li x2, 2415919062
c.sdsp x20, 0(sp)
andi x14, x20, 604
feq.s x19, f13, f18
csrrs x15, fflags, x0
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x16, 9(x11)
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x18, 2(x10)
lui x18, 438272
li x8, 2415919064
amoor.w x19, x20, (x8)
fmsub.d f13, f18, f16, f19, rmm
csrrs x18, fflags, x0
fcvt.d.lu f20, x14, dyn
csrrs x15, fflags, x0
li x11, 2415919038
c.sw x14, 16(x11)
li x14, -1 # SDModel boundary_value: integer boundary operand
min x17, x14, x13
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x18, x16, (x12)
c.srai x14, 19
cpop x13, x15
fmul.s f19, f15, f17, rtz
csrrs x19, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x19, x17, x18
li x16, 1 # SDModel boundary_value: integer boundary operand
ori x17, x16, -1486
li x15, 0 # SDModel boundary_value: integer boundary operand
srlw x16, x15, x14
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.aq x16, x13, (x10)
fence.i
li x11, 2415919069
amoor.w x18, x20, (x11)
sh1add.uw x19, x13, x20
fli.d f20, 65536.0
csrrs x19, fflags, x0
fsqrt.s f15, f19, dyn
csrrs x16, fflags, x0
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 5(x10)
ctzw x16, x15
li x12, 2415919053
sb x16, 8(x12)
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x19, x13
fcvt.l.d x17, f19, rtz
csrrs x20, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x15, x16
flt.s x19, f15, f13
csrrs x20, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x18, x13, 177
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 0(sp)
fcvt.w.s x13, f18, rne
csrrs x15, fflags, x0
fsgnjn.s f16, f20, f17
csrrs x13, fflags, x0
fcvt.l.s x15, f20, dyn
csrrs x13, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f15, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
flt.d x20, f14, f15
csrrs x18, fflags, x0
fle.s x15, f19, f13
csrrs x20, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x20, x13, 49
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f16, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919070
fsd f14, 7(x11)
csrrs x13, fflags, x0
fdiv.s f15, f14, f13, rup
csrrs x20, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
min x16, x16, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x18, 2(x12)
ctzw x13, x13
mul x16, x16, x14
sh2add.uw x18, x13, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 533536394 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4182006756 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f13, f20, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
ori x18, x19, 1661
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 4(x11)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
bset x19, x18, x13
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x16, x15
fmsub.d f18, f17, f14, f20, rmm
csrrs x15, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x18, x17, x15
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f16, f20, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
divuw x16, x14, x20
li x14, 1 # SDModel boundary_value: integer boundary operand
slti x19, x14, -469
and x13, x16, x20
fnmsub.d f19, f16, f14, f16, dyn
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f19, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fltq.d x13, f20, f18
csrrs x16, fflags, x0
fence.i
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x17, rtz
csrrs x17, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f19, f17, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f16, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x15, x16
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f15, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 15(x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f19, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x15
csrrs x16, fflags, x0
li x10, 2415919063
amomaxu.d.rl x20, x14, (x10)
srliw x17, x20, 2
sh1add x17, x13, x17
c.addi16sp sp, 16
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x15, 0(sp)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x17, x14
mulh x14, x14, x13
li x16, -1 # SDModel boundary_value: integer boundary operand
bexti x17, x16, 2
fadd.s f16, f18, f14, rne
csrrs x15, fflags, x0
clzw x14, x19
add x17, x13, x16
fmaxm.d f20, f18, f20
csrrs x16, fflags, x0
fmul.d f15, f17, f15, rup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f19, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
c.addi x16, -13
fmaxm.s f17, f20, f18
csrrs x15, fflags, x0
li x9, 2415919039
fsw f17, 6(x9)
csrrs x13, fflags, x0
li x9, 2415919043
c.ld x13, 8(x9)
c.lui x20, 0x1c
srl x17, x17, x17
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 16(sp)
fmax.s f14, f13, f18
csrrs x17, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x14, x14, (x12)
fadd.d f15, f18, f15, rup
csrrs x19, fflags, x0
fcvt.lu.d x18, f18, rmm
csrrs x18, fflags, x0
srlw x17, x17, x14
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 12(sp)
c.subw x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f15, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
bext x17, x19, x16
c.srli x13, 12
li x14, 1
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x19, frm, x14
remw x16, x19, x15
sllw x20, x19, x17
c.and x15, x15
li x19, 1 # SDModel boundary_value: integer boundary operand
add x18, x19, x14
fcvt.s.lu f19, x14, rtz
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x15, x15, x19
fminm.d f18, f20, f16
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f14, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
sllw x13, x17, x14
li x10, 2415919072
c.sd x15, 16(x10)
srli x14, x14, 40
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
cpopw x19, x13
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x16, x16, 49
li x20, 1 # SDModel boundary_value: integer boundary operand
mulhsu x17, x20, x16
fmin.d f20, f13, f13
csrrs x17, fflags, x0
li x9, 2415919060
fld f20, 14(x9)
csrrs x19, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x20, x13
c.and x15, x14
c.lui x15, 0xfffe7
bexti x14, x18, 35
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x20, x19, -1500
li x11, 2415919071
amomax.w x20, x20, (x11)
fcvt.d.l f19, x17, dyn
csrrs x15, fflags, x0
fmul.d f20, f14, f18, dyn
csrrs x13, fflags, x0
li x11, 2415919049
c.sd x15, 16(x11)
li x9, 2415919039
li x14, 0 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x14, x20, (x9)
c.mv x13, x16
sub x18, x18, x17
divuw x15, x20, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
mulw x15, x17, x14
max x18, x14, x17
bset x17, x18, x20
c.nop
li x15, 0 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
fnmsub.d f18, f20, f17, f17, rne
csrrs x18, fflags, x0
fence.i
min x19, x14, x15
fence iow, o
slt x13, x20, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fnmadd.d f20, f14, f16, f13, rup
csrrs x18, fflags, x0
li x11, 2415919055
amomax.w.aqrl x14, x16, (x11)
srli x18, x17, 24
c.addiw x14, 26
slliw x13, x17, 14
fmadd.s f14, f14, f20, f14, rtz
csrrs x16, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x15, dyn
csrrs x20, fflags, x0
sh2add x13, x20, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f15, rtz # Post data-sensitive cleanup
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