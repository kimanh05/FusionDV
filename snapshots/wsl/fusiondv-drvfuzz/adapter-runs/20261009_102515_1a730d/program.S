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
li x13, 0x3e9f6e8842ee3d72
li x14, 0x1820dd0d005e764
li x15, 0x823808d54e2cf29c
li x16, 0x927f9a2d6292bad1
li x17, 0x23f236ac929c9d46
li x18, 0xc4fe723e1375face
li x19, 0x16068b261ec18f5c
li x20, 0x9b63c30eb36f8e99
li x8, 0x7702d34f37fa82c0
fmv.d.x f13, x8
li x8, 0x3592023122d89c50
fmv.d.x f14, x8
li x8, 0xad51d5c235d36c45
fmv.d.x f15, x8
li x8, 0x479fd3e6cc3b2c6b
fmv.d.x f16, x8
li x8, 0x131d8484f36ab8a4
fmv.d.x f17, x8
li x8, 0xc9d6942929d45346
fmv.d.x f18, x8
li x8, 0xea1182e075517fef
fmv.d.x f19, x8
li x8, 0xa010cbacbcbc516d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x479a734c4dfa8115
sd x10, 0(x9)
li x10, 0x3ee8f0a58770da84
sd x10, 8(x9)
li x10, 0x3bce4583df866bd7
sd x10, 16(x9)
li x10, 0x5d3a1af498f3cf0a
sd x10, 24(x9)
li x10, 0xaf47e42ed441e13b
sd x10, 32(x9)
li x10, 0x1790d23f80e2f0ed
sd x10, 40(x9)
li x10, 0xb7883c48156e9a12
sd x10, 48(x9)
li x10, 0x22da85ee22511d84
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x14, x16
xor x13, x17, x16
flt.s x16, f13, f15
csrrs x14, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
clz x13, x20
li x9, 2415919072
amoand.w.rl x19, x19, (x9)
li x11, 2415919050
amoxor.w.aqrl x13, x15, (x11)
c.lui x20, 0xffffc
li x15, -1 # SDModel boundary_value: integer boundary operand
sraiw x15, x15, 29
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x19, x17
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 16(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x19, 16(x8)
fcvtmod.w.d x15, f20, rtz
csrrs x16, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
c.mv x18, x20
add.uw x20, x18, x18
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x17, x16, (x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsgnjn.d f20, f14, f16
csrrs x16, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x17, x20, 41
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f17, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f20, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919053
amoand.d.rl x19, x18, (x8)
fence.i
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x13, x18
fcvt.s.w f18, x16, dyn
csrrs x18, fflags, x0
li x9, 2415919038
amominu.d.aq x19, x16, (x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f15, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919038
amomaxu.d.aqrl x16, x17, (x8)
flt.d x17, f19, f16
csrrs x20, fflags, x0
c.nop
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x17, rmm
csrrs x20, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x18, x16, x14
fence.tso
ori x14, x14, -601
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 12(x12)
li x8, 2415919051
amoadd.d.rl x17, x15, (x8)
li x19, 0 # SDModel boundary_value: integer boundary operand
bclr x15, x19, x15
fcvt.l.s x13, f17, dyn
csrrs x15, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 0(x8)
li x10, 2415919038
amoand.w.aq x17, x17, (x10)
fmul.s f15, f16, f15, rne
csrrs x16, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x17, x17, 1834
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x13, 13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f20, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919048
lh x15, 11(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fle.d x18, f16, f14
csrrs x15, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x17, x13, x16
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f17, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
lui x18, 933888
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x17, x14
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f13, 10(x9)
csrrs x13, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
slli.uw x14, x14, 28
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x15, x18, x14
fmv.x.d x14, f20
csrrs x14, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x13, x18, 17
bset x16, x13, x20
lui x20, 622592
fcvt.w.d x18, f13, rmm
csrrs x19, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x17, 0(x8)
sh2add.uw x16, x20, x13
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f17, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.addi x18, 19
fmv.w.x f13, x20
csrrs x18, fflags, x0
fence.i
srli x17, x17, 31
c.li x15, 2
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x16, 5(x9)
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x18, 8(x9)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x14, x16
li x18, 1 # SDModel boundary_value: integer boundary operand
srlw x16, x18, x17
fmadd.d f18, f17, f17, f14, rmm
csrrs x19, fflags, x0
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 1(x10)
csrrs x13, fflags, x0
li x11, 2415919040
c.sd x14, 16(x11)
li x10, 2415919066
sd x14, 5(x10)
fsqrt.d f15, f15, rdn
csrrs x13, fflags, x0
c.addiw x14, -11
li x12, 2415919068
c.sd x13, 16(x12)
fence.i
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x15, x19, x17
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x17, x19, 36
fence.tso
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x14, x19
fsgnjn.s f19, f20, f18
csrrs x13, fflags, x0
li x11, 2415919048
amomaxu.d x19, x16, (x11)
bset x16, x18, x17
li x18, -1 # SDModel boundary_value: integer boundary operand
c.addi x18, 24
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x15, -1
div x13, x19, x19
li x8, 2415919063
ld x20, 5(x8)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x14, rne
csrrs x18, fflags, x0
sra x14, x17, x13
srai x14, x14, 23
binv x15, x20, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 3703359317 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4097803370 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f13, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsub.d f14, f17, f19, dyn
csrrs x15, fflags, x0
fmsub.d f16, f14, f19, f17, dyn
csrrs x15, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x19
csrrs x20, fflags, x0
binv x19, x14, x13
divuw x13, x16, x15
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d x19, x19, (x12)
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 7(x9)
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
c.or x13, x14
fmax.s f15, f18, f18
csrrs x15, fflags, x0
fence.tso
add x14, x13, x18
li x18, 1 # SDModel boundary_value: integer boundary operand
and x14, x18, x14
li x9, 2415919046
amomaxu.d.rl x16, x14, (x9)
fmaxm.s f15, f14, f20
csrrs x16, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 8(x11)
fsub.d f13, f15, f19, dyn
csrrs x18, fflags, x0
feq.d x14, f20, f18
csrrs x15, fflags, x0
li x12, 2415919059
lw x17, 4(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnjn.s f13, f18, f17
csrrs x20, fflags, x0
srlw x15, x16, x19
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x19, x14, (x10)
fclass.d x19, f13
csrrs x17, fflags, x0
sext.h x15, x16
fcvt.d.wu f14, x14
csrrs x13, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
mulw x14, x13, x15
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x16, x19, x20
sext.b x13, x18
li x14, 0 # SDModel boundary_value: integer boundary operand
bclri x13, x14, 6
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f15, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fli.d f20, 0x1.0p-3
csrrs x20, fflags, x0
fmaxm.s f18, f17, f19
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x14, x16, (x12)
fsgnj.d f14, f15, f14
csrrs x15, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x19, x20, x17
li x8, 2415919046
sw x17, 4(x8)
li x11, 2415919043
li x20, -1 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x20, x13, (x11)
li x20, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x20, x14
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x13
csrrs x18, fflags, x0
bset x19, x18, x16
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
max x14, x14, x16
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x20, 16(x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 3791117986 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2001517176 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f14, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x19, x17, x16
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x18, x17, x17
fminm.s f15, f14, f15
csrrs x15, fflags, x0
li x11, 2415919068
amomin.d x19, x19, (x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -7785801136176601993 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -9090409036529957655 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f18, f14, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x20, x19, x16
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x19, x13
sub x19, x18, x15
li x18, -1 # SDModel boundary_value: integer boundary operand
c.add x17, x18
li x10, 2415919061
sb x13, 13(x10)
zext.h x15, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f19, f20, f19, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
slli x20, x19, 46
fcvt.w.d x18, f16, dyn
csrrs x14, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
ctzw x13, x15
srai x13, x15, 24
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x16
csrrs x16, fflags, x0
add x19, x15, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f19, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
sh3add.uw x19, x17, x19
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f15, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fnmadd.d f18, f15, f16, f17, rne
csrrs x19, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bset x19, x16, x18
slliw x13, x18, 4
fcvt.s.d f14, f14, rmm
csrrs x15, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x20, x13, x14
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x19, 3(x10)
li x9, 2415919068
c.ld x14, 8(x9)
fsgnjn.s f14, f19, f17
csrrs x14, fflags, x0
c.addw x14, x13
sraiw x13, x17, 18
li x13, -1 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x16, x18, (x10)
li x11, 2415919040
amoxor.w.aqrl x13, x18, (x11)
li x12, 2415919039
amoadd.d.rl x16, x17, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f18, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f16, f14, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.srai x14, 61
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f15, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f13, f19, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
clzw x13, x20
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x16, x14, x13
fli.s f20, 0x1.0p-15
csrrs x13, fflags, x0
fsgnjn.d f17, f17, f20
csrrs x14, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x15, x18, 62
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x20, x19
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x16, x13
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f20, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919038
fsd f15, 12(x11)
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fminm.s f20, f17, f15
csrrs x16, fflags, x0
maxu x19, x20, x19
slt x13, x19, x17
fle.s x20, f16, f15
csrrs x19, fflags, x0
c.subw x13, x15
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x18, x13, (x10)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x14, x18, x13
sh2add x17, x18, x17
fence rw, r
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f17, f14, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
div x15, x18, x15
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 15(x11)
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 13(x11)
csrrs x16, fflags, x0
fdiv.d f13, f14, f14, rdn
csrrs x20, fflags, x0
binv x20, x15, x17
li x9, 2415919048
lbu x17, 12(x9)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x13, x14
sh3add.uw x16, x19, x18
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x16, x19, 1134
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x19, x15, (x10)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
bset x14, x14, x17
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x18, x14
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f15, f19, f15, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919040
lb x20, 0(x11)
fleq.s x13, f15, f18
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x13, rup
csrrs x16, fflags, x0
mul x14, x14, x20
li x2, 2415919043
c.swsp x15, 16(sp)
fsgnjn.d f14, f14, f20
csrrs x18, fflags, x0
sub x18, x14, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f17, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919060
fsw f13, 6(x9)
csrrs x13, fflags, x0
sllw x13, x19, x14
fcvt.s.l f13, x15, rmm
csrrs x16, fflags, x0
lui x17, 49152
divuw x17, x17, x13
fadd.s f14, f19, f19, rtz
csrrs x17, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 0(sp)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f14, f13, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fle.d x16, f14, f18
csrrs x13, fflags, x0
c.or x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f17, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f15, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fltq.s x17, f13, f17
csrrs x19, fflags, x0
fmaxm.s f14, f17, f16
csrrs x14, fflags, x0
fltq.d x17, f15, f15
csrrs x19, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x18
csrrs x18, fflags, x0
c.ebreak
fmv.x.w x14, f19
csrrs x20, fflags, x0
fence.i
li x12, 2415919041
amoor.w.aqrl x13, x18, (x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f20, f19, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
sext.h x16, x15
fli.d f19, nan
csrrs x15, fflags, x0
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x19, 2(x11)
li x20, 0 # SDModel boundary_value: integer boundary operand
sltiu x18, x20, -1151
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f20, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
mul x14, x13, x16
c.addi16sp sp, 16
li x12, 2415919044
amoswap.d.aq x19, x15, (x12)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x17, x13, x14
fcvt.w.d x15, f19, rmm
csrrs x15, fflags, x0
li x10, 2415919057
amoor.w.rl x19, x15, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f18, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvtmod.w.d x14, f16, rtz
csrrs x13, fflags, x0
divuw x18, x16, x13
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x17, x18
sltu x15, x17, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fdiv.d f14, f16, f19, dyn
csrrs x16, fflags, x0
divuw x17, x20, x17
li x12, 2415919041
sw x13, 13(x12)
clz x14, x16
li x8, 2415919032
amoadd.w.rl x15, x19, (x8)
fdiv.d f20, f18, f18, rne
csrrs x15, fflags, x0
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x17, 14(x11)
li x12, 2415919038
amomaxu.d.aqrl x19, x14, (x12)
srl x13, x19, x19
fence.i
clzw x20, x16
li x19, 1 # SDModel boundary_value: integer boundary operand
ori x19, x19, 1202
fmaxm.d f14, f16, f20
csrrs x15, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x14, 2
li x8, 2415919058
lh x14, 10(x8)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
addw x15, x14, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f15, f14, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919035
amoadd.d.aqrl x13, x17, (x8)
c.ebreak
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.srai x13, 12
fence.i
fli.s f18, 0.75
csrrs x17, fflags, x0
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 13(x9)
csrrs x19, fflags, x0
ctz x16, x19
fminm.s f16, f20, f13
csrrs x18, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f16, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -4177188214850582982
csrrs x20, mtval, x13
li x12, 2415919045
amomin.w x17, x14, (x12)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bset x15, x18, x15
fcvt.d.s f19, f17
csrrs x14, fflags, x0
li x10, 2415919051
lh x20, 3(x10)
fclass.d x17, f17
csrrs x15, fflags, x0
csrrsi x19, mscratch, 6
fence.i
li x18, -1 # SDModel boundary_value: integer boundary operand
minu x15, x18, x16
fmsub.s f17, f19, f19, f19, dyn
csrrs x20, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x15, x19, 3
flt.s x13, f17, f15
csrrs x17, fflags, x0
sltu x19, x14, x20
fsgnjn.s f14, f15, f15
csrrs x20, fflags, x0
fminm.s f18, f17, f14
csrrs x16, fflags, x0
fcvt.d.lu f13, x14, rup
csrrs x17, fflags, x0
c.and x15, x15
c.nop
li x18, 1
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x14, mcause, x18
c.mv x14, x13
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.aq x14, x14, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f20, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x14, x15
li x11, 2415919069
flw f19, 8(x11)
csrrs x20, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x17, x17
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x19, x19, (x9)
fltq.s x20, f13, f20
csrrs x15, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x18, x14
fli.s f13, 128.0
csrrs x15, fflags, x0
li x8, 2415919036
c.lw x13, 0(x8)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f20, f17, f13, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmul.s f17, f15, f17, rne
csrrs x13, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
sh2add x14, x14, x16
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x20, dyn
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919043
lw x15, 16(x12)
c.li x14, 13
srl x18, x18, x20
mulhu x17, x20, x15
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x14, x16
feq.d x20, f13, f18
csrrs x19, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x20, x13
fcvt.s.w f16, x13, dyn
csrrs x14, fflags, x0
c.sub x14, x13
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x20, x16, x13
fround.d f20, f19, dyn
csrrs x17, fflags, x0
ori x16, x19, -1539
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f19, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919034
ld x16, 8(x11)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x16, x14
sh2add x15, x20, x15
remuw x15, x19, x14
fround.s f16, f16, rtz
csrrs x16, fflags, x0
slti x20, x13, -1153
clzw x14, x13
fmin.d f16, f17, f17
csrrs x14, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x2, 2415919049
c.sdsp x16, 8(sp)
c.nop
sll x18, x13, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f13, f15, f16, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.d f20, f14, f20
csrrs x16, fflags, x0
li x9, 2415919046
sb x16, 12(x9)
fltq.d x20, f14, f18
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f18, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x15, x18, x16
fcvt.d.l f17, x15, dyn
csrrs x15, fflags, x0
li x11, 2415919037
ld x20, 15(x11)
fli.s f18, 2.0
csrrs x13, fflags, x0
flt.s x17, f14, f14
csrrs x15, fflags, x0
li x11, 2415919034
c.sw x15, 0(x11)
fmv.x.d x13, f19
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f18, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919057
amoadd.w.aqrl x18, x13, (x9)
c.sub x13, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f18, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x15, 0(x10)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x16, x16, 22
fence.i
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x17, 8(sp)
li x9, 2415919032
lhu x20, 5(x9)
sllw x17, x18, x14
andi x15, x17, -1775
fmax.d f20, f19, f19
csrrs x16, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sh3add x14, x17, x19
fence.i
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x16, x17
fli.d f19, 2.5
csrrs x20, fflags, x0
fence.i
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 9(x12)
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 13(x8)
fcvtmod.w.d x17, f17, rtz
csrrs x15, fflags, x0
srliw x16, x14, 27
c.xor x14, x15
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x18, x16, 1189
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 13(x8)
csrrs x20, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 16(sp)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f13, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmaxm.s f15, f15, f20
csrrs x20, fflags, x0
fminm.d f14, f16, f18
csrrs x17, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x20, x18, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f13, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x14, 12(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f14, f18, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x17, x20, (x9)
froundnx.s f13, f14, dyn
csrrs x18, fflags, x0
fmul.d f16, f20, f20, rup
csrrs x14, fflags, x0
li x2, 2415919061
c.sdsp x14, 8(sp)
fcvt.wu.d x19, f13, rdn
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x14, x15
fcvt.l.s x13, f20, rne
csrrs x17, fflags, x0
fmin.d f15, f16, f19
csrrs x16, fflags, x0
c.nop
fli.s f14, 0.25
csrrs x19, fflags, x0
fnmsub.s f15, f20, f16, f17, rdn
csrrs x17, fflags, x0
mul x15, x16, x19
li x10, 2415919064
sh x18, 5(x10)
fmv.w.x f17, x18
csrrs x16, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f13, f19, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919066
sh x13, 16(x8)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x20, x13, x20
li x16, 1 # SDModel boundary_value: integer boundary operand
sext.b x19, x16
fmv.x.w x15, f15
csrrs x20, fflags, x0
slli.uw x13, x14, 55
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x17, -29
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclri x18, x18, 54
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x13, x18, (x9)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x20, x19, (x9)
fadd.s f15, f19, f13, rtz
csrrs x18, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
slti x19, x15, -1278
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f19, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919036
lw x20, 14(x10)
fdiv.d f20, f18, f14, rup
csrrs x19, fflags, x0
sh2add x13, x17, x13
flt.s x15, f15, f17
csrrs x18, fflags, x0
sh3add.uw x16, x14, x19
fnmsub.d f18, f15, f15, f19, rdn
csrrs x17, fflags, x0
li x9, 2415919052
fsd f13, 7(x9)
csrrs x15, fflags, x0
fmv.x.d x14, f20
csrrs x17, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
slli x17, x19, 45
sllw x20, x17, x15
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x15, 12(sp)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x19, x17, x14
slt x17, x13, x14
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x14, 52
fsub.s f13, f13, f17, rtz
csrrs x16, fflags, x0
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 2(x12)
fmaxm.s f15, f20, f18
csrrs x18, fflags, x0
fence.i
slli.uw x20, x18, 25
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 7636625511999128975 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -1894951710976909639 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f20, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmin.s f16, f17, f17
csrrs x13, fflags, x0
c.sub x14, x15
fmsub.d f18, f13, f14, f15, dyn
csrrs x16, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x14, x14, (x8)
mulw x16, x20, x20
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
c.srli x13, 59
subw x13, x16, x20
li x13, 1 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 4(x12)
divu x16, x17, x19
lui x18, 786432
li x10, 2415919053
sh x14, 14(x10)
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x17, x16
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 16(sp)
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 11(x10)
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f20, f18, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
clz x15, x17
li x16, -1 # SDModel boundary_value: integer boundary operand
sext.h x15, x16
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x19, x15
mulw x17, x17, x15
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f15, f16, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 1(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f20, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.d f18, f14, dyn
csrrs x17, fflags, x0
fence.i
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x17, rup
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f17, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x19, rne
csrrs x20, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srai x13, 26
fltq.s x18, f14, f16
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f18, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fle.s x13, f19, f17
csrrs x17, fflags, x0
addw x17, x18, x19
fli.d f19, 0.625
csrrs x17, fflags, x0
subw x17, x19, x17
fmaxm.s f17, f20, f13
csrrs x16, fflags, x0
fence w, w
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x13, x15
fcvt.s.lu f13, x18, rne
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f20, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x16, x18, x15
froundnx.s f20, f14, rtz
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmv.d.x f14, x13
csrrs x17, fflags, x0
fmax.d f14, f17, f13
csrrs x15, fflags, x0
froundnx.d f13, f13, rdn
csrrs x16, fflags, x0
xor x17, x18, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f15, f19, f13, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 3749677188131402807
csrrc x20, cycle, x13
min x20, x17, x20
li x18, 7056477132648997662
csrrw x13, dscratch1, x18
li x11, 2415919048
fld f18, 3(x11)
csrrs x20, fflags, x0
fmv.w.x f13, x19
csrrs x14, fflags, x0
fence.i
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
binv x16, x20, x19
li x17, 0 # SDModel boundary_value: integer boundary operand
slli x13, x17, 46
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x20, x18
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x18, 12(sp)
li x9, 2415919057
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x16, x16, (x9)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x13, x17
c.lui x20, 0x8
li x17, 0 # SDModel boundary_value: integer boundary operand
addiw x13, x17, -1303
li x10, 2415919062
amoadd.d.rl x15, x16, (x10)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f19, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x19, x20, x18
clzw x16, x13
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x17, x17, (x12)
orc.b x13, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f13, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919052
amoand.w.aqrl x18, x20, (x9)
fmul.d f18, f19, f16, rtz
csrrs x13, fflags, x0
li x8, 2415919048
amoand.w.aqrl x15, x19, (x8)
sltiu x19, x14, 1427
bclr x13, x18, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x14, x13
c.lui x15, 0x1d
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x20, x19
fcvt.w.d x19, f13, dyn
csrrs x20, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x18, x19, x16
c.ebreak
li x16, 808862394044864445
csrrc x18, instret, x16
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x13, x20, x13
fmv.w.x f19, x17
csrrs x15, fflags, x0
fmin.d f18, f14, f14
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f16, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x20, x15, 3
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x19, x15, (x9)
li x11, 2415919046
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x17, x13, (x11)
fsub.d f15, f18, f15, rtz
csrrs x20, fflags, x0
li x12, 2415919052
amoor.w.rl x18, x15, (x12)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x13, x15
flt.s x14, f17, f17
csrrs x20, fflags, x0
zext.h x13, x20
li x9, 2415919039
fld f13, 1(x9)
csrrs x16, fflags, x0
flt.s x20, f17, f13
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmul.s f19, f13, f18, rtz
csrrs x20, fflags, x0
c.andi x15, -8
fmax.s f19, f16, f13
csrrs x15, fflags, x0
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 8(x12)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mul x14, x18, x17
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x20, x19, x16
li x10, 2415919052
amoand.d.rl x19, x15, (x10)
fminm.d f14, f13, f13
csrrs x19, fflags, x0
lui x13, 741376
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sll x18, x13, x13
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x15, x17
bseti x19, x20, 51
slli x13, x15, 51
fence.i
c.and x13, x15
li x2, 2415919060
c.ldsp x18, 0(sp)
sh1add.uw x15, x15, x19
li x18, -1 # SDModel boundary_value: integer boundary operand
mulhu x14, x18, x20
li x9, 2415919048
c.ld x15, 0(x9)
fmv.x.d x16, f20
csrrs x17, fflags, x0
fence.i
and x13, x19, x15
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x18, x20
cpopw x16, x15
li x12, 2415919059
lh x14, 9(x12)
froundnx.s f17, f15, dyn
csrrs x14, fflags, x0
andi x13, x17, 1980
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x16, x18
cpop x16, x19
fdiv.s f13, f14, f20, rtz
csrrs x13, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x19, x14, (x12)
srai x20, x15, 8
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x18, dyn
csrrs x16, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x18, x14, -66
bset x14, x16, x20
fmin.d f14, f14, f19
csrrs x13, fflags, x0
li x9, 2415919035
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x17, x20, (x9)
fence.i
li x8, 2415919058
amoswap.d.aqrl x16, x14, (x8)
sltu x15, x13, x20
li x15, 1 # SDModel boundary_value: integer boundary operand
addiw x20, x15, 429
li x8, 2415919050
lwu x17, 15(x8)
li x2, 2415919059
c.sdsp x13, 16(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f14, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
srliw x15, x15, 17
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x18, x14, (x8)
li x12, 2415919060
amoswap.w.rl x17, x16, (x12)
fclass.d x19, f15
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x18, x15, x19
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 0(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 6748058362342050098 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f18, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.d.l f15, x19, dyn
csrrs x18, fflags, x0
c.nop
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 0(sp)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x20, x16
fence.tso
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x13, 7(x9)
fli.d f15, 256.0
csrrs x14, fflags, x0
feq.d x19, f18, f16
csrrs x16, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x13, x20, x14
li x10, 2415919061
amoxor.d x13, x17, (x10)
sllw x17, x19, x16
clz x14, x16
fcvt.s.w f15, x16, rdn
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f16, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x16, rup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f16, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
ctzw x16, x16
divu x20, x17, x14
ctzw x14, x16
csrrci x14, dcsr, 13
fsub.d f14, f17, f14, dyn
csrrs x18, fflags, x0
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 12(x11)
li x8, 2415919064
amomax.w.rl x20, x18, (x8)
li x10, 2415919033
lw x13, 6(x10)
divu x15, x17, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f13, f17, f19, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
bext x18, x16, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f20, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.li x13, 30
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x20, x15, (x8)
bset x20, x18, x17
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x18, x14
c.slli x20, 29
li x12, 2415919043
amominu.w.aqrl x17, x13, (x12)
li x12, 2415919067
amoxor.w.aqrl x20, x20, (x12)
fence ir, ior
lui x17, 909312
fdiv.d f20, f16, f19, dyn
csrrs x17, fflags, x0
fmax.s f15, f20, f13
csrrs x17, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sext.b x14, x16
sh1add x14, x18, x19
froundnx.d f17, f17, dyn
csrrs x15, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w x19, x20, (x9)
c.lui x13, 0xffffd
li x10, 2415919051
sd x13, 9(x10)
c.ebreak
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f14, f18, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 16(x9)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 16(sp)
fleq.d x16, f17, f13
csrrs x17, fflags, x0
fsqrt.d f17, f13, rdn
csrrs x15, fflags, x0
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 8(x12)
add.uw x19, x15, x17
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x15, 8(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f15, rmm # Post data-sensitive cleanup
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