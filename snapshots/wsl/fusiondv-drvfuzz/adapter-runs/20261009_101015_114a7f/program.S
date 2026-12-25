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
li x13, 0x2eae9bf46affbc82
li x14, 0xecc5f8c55d76d64c
li x15, 0xa59b7b1c924bf110
li x16, 0xb16fa48c96b42314
li x17, 0xb52228cc705592c7
li x18, 0xdec1313334ce92fb
li x19, 0xfabb7e82c02ff142
li x20, 0x86ca8d0b48eeb06c
li x8, 0xd33a559f383c5d08
fmv.d.x f13, x8
li x8, 0xccb37a8e597297f2
fmv.d.x f14, x8
li x8, 0xa587d1c4c6884572
fmv.d.x f15, x8
li x8, 0x3821bd8d2d52a1dc
fmv.d.x f16, x8
li x8, 0xe38d9a4e564709cc
fmv.d.x f17, x8
li x8, 0xbec17d4d0bfad81b
fmv.d.x f18, x8
li x8, 0xfa57a81320dee992
fmv.d.x f19, x8
li x8, 0xf502fd7933426b89
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe98d2c0aed8a2d6c
sd x10, 0(x9)
li x10, 0x7b3c5f096def8f3e
sd x10, 8(x9)
li x10, 0x113e0ed21feceefd
sd x10, 16(x9)
li x10, 0x6a51d9d037316f10
sd x10, 24(x9)
li x10, 0x1136b1416f0b9501
sd x10, 32(x9)
li x10, 0x2b07d1a3881b5f7a
sd x10, 40(x9)
li x10, 0x6710b77dc69a2975
sd x10, 48(x9)
li x10, 0x3a88e9e33b571f0
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x9, 2415919032
fsd f15, 2(x9)
csrrs x20, fflags, x0
li x10, 2415919056
amomaxu.w.rl x19, x18, (x10)
divu x17, x14, x18
li x12, 2415919032
amominu.d x16, x14, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f19, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x19, 5(x10)
fli.s f20, 0.25
csrrs x20, fflags, x0
li x9, 2415919040
amoadd.d.aq x20, x19, (x9)
xor x16, x16, x15
li x8, 2415919049
sd x17, 8(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919034
fsw f15, 0(x12)
csrrs x16, fflags, x0
fround.d f18, f14, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f20, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f20, f15, f20, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.aq x14, x15, (x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f13, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnj.s f18, f15, f19
csrrs x15, fflags, x0
fltq.d x14, f16, f14
csrrs x17, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
or x18, x17, x20
fcvt.d.l f17, x20, rup
csrrs x18, fflags, x0
fmadd.s f13, f16, f18, f18, dyn
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f17, f18, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnj.d f13, f17, f19
csrrs x13, fflags, x0
li x12, 2415919041
c.sd x14, 8(x12)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x15, x16, (x12)
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 12(x11)
fence.tso
li x13, 1 # SDModel boundary_value: integer boundary operand
xor x16, x13, x19
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x13
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f15, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvtmod.w.d x20, f13, rtz
csrrs x19, fflags, x0
cpopw x16, x19
li x10, 2415919045
amoadd.d.aqrl x16, x19, (x10)
xor x15, x16, x18
sltu x15, x13, x15
li x12, 2415919044
sh x20, 14(x12)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x18, x15
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x15, x14
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x16, x18
c.and x13, x15
li x10, 2415919058
amoadd.d x17, x19, (x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f16, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.s f14, f19, f17
csrrs x18, fflags, x0
fmv.x.d x15, f18
csrrs x15, fflags, x0
c.srli x13, 24
sltiu x18, x17, -17
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 16(sp)
fcvt.d.s f20, f19
csrrs x15, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x14, x15
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x14, x16, x20
fminm.s f20, f20, f18
csrrs x20, fflags, x0
li x11, 2415919071
fld f20, 7(x11)
csrrs x13, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
zext.h x18, x14
froundnx.s f17, f14, rmm
csrrs x16, fflags, x0
li x9, 2415919056
amoand.w.aqrl x14, x18, (x9)
c.addi x20, -25
bseti x19, x19, 10
fnmadd.s f19, f13, f16, f19, dyn
csrrs x20, fflags, x0
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 3(x10)
csrrs x14, fflags, x0
sh2add.uw x19, x19, x17
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x19, x16, (x12)
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x20, x20
li x13, 0 # SDModel boundary_value: integer boundary operand
c.addi x13, 27
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
bext x13, x16, x14
c.ebreak
c.xor x15, x15
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 11(x8)
add x17, x13, x20
li x15, 0 # SDModel boundary_value: integer boundary operand
srlw x18, x15, x18
fcvt.wu.s x17, f19, dyn
csrrs x19, fflags, x0
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 4(x10)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x16, rdn
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.andi x13, -25
lui x20, 970752
li x19, 0 # SDModel boundary_value: integer boundary operand
sh2add x17, x19, x17
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x13, x13, x17
li x11, 2415919057
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x15, x15, (x11)
fround.s f20, f20, rmm
csrrs x18, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f17, f16, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fleq.s x18, f18, f18
csrrs x18, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 16(x11)
sh2add x14, x16, x19
li x17, 1 # SDModel boundary_value: integer boundary operand
min x17, x17, x18
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 4(x10)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
fence o, o
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 3(x10)
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x19, x14
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x14, x17, 18
fnmadd.d f17, f16, f15, f19, dyn
csrrs x13, fflags, x0
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x18, 14(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x19, x15
slliw x18, x17, 19
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x18, x13, 22
clzw x16, x16
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
fmax.s f14, f20, f17
csrrs x16, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 0(x8)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x14, rup
csrrs x16, fflags, x0
feq.s x18, f17, f14
csrrs x20, fflags, x0
subw x14, x13, x13
li x17, 58451574673486765
li x17, -1 # SDModel boundary_value: integer boundary operand
csrrs x15, cycle, x17
c.addi16sp sp, 16
li x17, 0 # SDModel boundary_value: integer boundary operand
srl x13, x17, x17
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x13, x14, (x12)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x20, x18, x16
bset x16, x13, x14
li x15, 1 # SDModel boundary_value: integer boundary operand
c.andi x15, -4
addw x13, x15, x17
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x19, x20
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f18, f15, f14, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
add x20, x17, x17
addiw x19, x15, 280
fli.s f17, 32768.0
csrrs x14, fflags, x0
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 4(x8)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f13, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x15, x20, (x12)
mul x19, x15, x15
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x14, x15, 11
bext x17, x18, x15
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x20, x17, x17
li x2, 2415919065
c.ldsp x20, 8(sp)
li x15, -9223372036854775797
csrrs x18, mcause, x15
li x9, 2415919065
c.sw x15, 12(x9)
li x12, 2415919061
amoswap.w.rl x17, x15, (x12)
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x13, x13, x17
c.addi16sp sp, 16
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x20, x17, x14
fli.s f14, 8.0
csrrs x20, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sub x15, x17, x15
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
slli x19, x15, 30
clz x15, x18
fcvt.l.d x19, f15, rtz
csrrs x16, fflags, x0
fminm.d f20, f13, f15
csrrs x14, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
srli x17, x14, 29
fmv.d.x f16, x18
csrrs x17, fflags, x0
fmv.x.d x17, f14
csrrs x18, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x18, x19, (x9)
fround.s f16, f15, rtz
csrrs x16, fflags, x0
divu x17, x13, x18
fle.s x20, f19, f18
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f15, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
or x19, x15, x19
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x14, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x15, x14, (x10)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x13, dyn
csrrs x13, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x15, 16(sp)
c.or x14, x14
fround.s f13, f16, rne
csrrs x15, fflags, x0
binv x16, x17, x14
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x16, rup
csrrs x20, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f17, f14, f20, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x15
csrrs x17, fflags, x0
sra x15, x14, x18
li x10, 2415919048
amominu.w x14, x18, (x10)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x17, x17
bclri x16, x19, 5
fence.i
li x2, 2415919069
c.sdsp x16, 0(sp)
fmsub.d f19, f20, f19, f18, dyn
csrrs x18, fflags, x0
fmaxm.s f19, f18, f20
csrrs x19, fflags, x0
cpopw x20, x14
li x8, 2415919049
amoor.w x19, x16, (x8)
cpopw x19, x19
li x8, 2415919038
amoswap.w.aqrl x18, x13, (x8)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
addi x17, x19, -1158
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x13, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f17, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
mulhsu x13, x19, x14
bset x20, x16, x15
fcvtmod.w.d x17, f20, rtz
csrrs x13, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x19, x19, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.addiw x13, 1
mulhu x16, x19, x18
li x17, -1 # SDModel boundary_value: integer boundary operand
bset x13, x17, x14
li x11, 2415919036
amomaxu.w.aq x15, x13, (x11)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x16, x18, x18
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x14
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f14, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
sh3add.uw x13, x15, x19
froundnx.d f16, f20, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f18, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmin.s f14, f14, f20
csrrs x13, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x14, x15, (x11)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srai x20, x15, 44
fmsub.d f16, f16, f20, f18, dyn
csrrs x13, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x17
csrrs x19, fflags, x0
minu x15, x17, x14
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
binv x14, x16, x18
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x9)
fmsub.s f17, f17, f14, f19, rmm
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f19, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f17, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
srliw x17, x13, 10
fsgnjx.s f14, f15, f15
csrrs x13, fflags, x0
remu x17, x18, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f17, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f16, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
lui x17, 937984
fltq.s x18, f18, f15
csrrs x18, fflags, x0
fadd.d f14, f18, f17, dyn
csrrs x14, fflags, x0
li x12, 2415919061
amoswap.w.rl x20, x13, (x12)
li x18, 0 # SDModel boundary_value: integer boundary operand
andi x16, x18, 1404
sext.h x15, x13
fcvt.lu.d x15, f19, rmm
csrrs x20, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x19, x13, 12
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f15, f13, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
sllw x14, x14, x17
fle.d x16, f16, f13
csrrs x18, fflags, x0
fnmsub.d f17, f17, f17, f15, rmm
csrrs x14, fflags, x0
c.srli x13, 29
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x20, x14, x15
fence ir, r
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x20, dyn
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x13, dyn
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f19, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x15
csrrs x17, fflags, x0
max x17, x16, x15
rem x14, x14, x20
c.addi x18, 26
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f14, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919069
fsw f20, 14(x12)
csrrs x14, fflags, x0
fnmsub.d f14, f20, f20, f15, dyn
csrrs x19, fflags, x0
c.nop
fmv.x.d x18, f18
csrrs x18, fflags, x0
fence.tso
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
addw x15, x13, x15
li x11, 2415919063
amoor.w.aqrl x18, x18, (x11)
fcvt.d.w f20, x16
csrrs x14, fflags, x0
cpop x18, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f13, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fadd.d f19, f19, f15, rne
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f14, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
cpopw x16, x15
fmaxm.s f15, f20, f17
csrrs x13, fflags, x0
froundnx.s f17, f15, rup
csrrs x20, fflags, x0
fdiv.d f20, f15, f14, dyn
csrrs x20, fflags, x0
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f15, 9(x9)
csrrs x17, fflags, x0
c.subw x14, x15
li x10, 2415919049
fsd f15, 8(x10)
csrrs x20, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x17, x19, x14
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 9(x11)
fli.d f20, 1.5
csrrs x16, fflags, x0
li x12, 2415919057
amoswap.d x15, x18, (x12)
fround.s f19, f16, dyn
csrrs x15, fflags, x0
fleq.s x16, f13, f16
csrrs x18, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
c.addi x18, -27
fmaxm.d f14, f20, f15
csrrs x13, fflags, x0
li x2, 2415919061
c.ldsp x18, 8(sp)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x14, 16(sp)
li x15, 0 # SDModel boundary_value: integer boundary operand
sh1add x18, x15, x19
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f14, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 3(x10)
csrrs x20, fflags, x0
li x2, 2415919070
c.ldsp x19, 0(sp)
fmv.x.w x19, f15
csrrs x14, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srli x14, 22
fcvt.lu.s x17, f13, rne
csrrs x20, fflags, x0
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
sh2add.uw x15, x16, x18
fcvt.w.d x14, f20, rmm
csrrs x13, fflags, x0
srlw x17, x15, x20
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclri x16, x18, 26
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x14, dyn
csrrs x16, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 16(sp)
fmadd.s f15, f14, f16, f17, rup
csrrs x16, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x18, rup
csrrs x17, fflags, x0
max x19, x18, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
clz x16, x19
fence.i
mulhu x14, x17, x14
li x13, -2416356039118872284
li x13, 1 # SDModel boundary_value: integer boundary operand
csrrc x20, dscratch1, x13
fence.i
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x13, x16, 22
fmul.d f14, f13, f14, rtz
csrrs x13, fflags, x0
li x19, 1107368592
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x13, dcsr, x19
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x16, x16, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.d.s f18, f17
csrrs x16, fflags, x0
sra x14, x20, x16
fence.i
fmadd.d f19, f14, f18, f17, dyn
csrrs x15, fflags, x0
li x11, 2415919040
li x13, -1 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x13, x16, (x11)
fnmadd.s f17, f14, f14, f13, rdn
csrrs x13, fflags, x0
fcvt.lu.s x13, f17, dyn
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add x14, x13, x13
fsub.d f17, f19, f13, rtz
csrrs x17, fflags, x0
fence orw, io
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x16, x13
fli.d f20, 0.4375
csrrs x19, fflags, x0
fadd.d f13, f16, f19, dyn
csrrs x19, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.aq x16, x17, (x10)
li x18, -1 # SDModel boundary_value: integer boundary operand
sll x18, x18, x14
li x9, 2415919062
amomin.d x16, x18, (x9)
fltq.d x18, f16, f19
csrrs x20, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
minu x16, x17, x19
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x18, x18, x20
li x9, 2415919067
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x16, x16, (x9)
li x15, 0 # SDModel boundary_value: integer boundary operand
sh3add x20, x15, x19
li x9, 2415919047
amoand.w.aq x16, x14, (x9)
li x2, 2415919059
c.swsp x15, 12(sp)
fle.s x17, f20, f18
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f19, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x13, x19, (x10)
c.slli x13, 51
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x17, dyn
csrrs x13, fflags, x0
mul x16, x15, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x16, x19
clzw x18, x20
fence.i
subw x17, x15, x16
fround.s f19, f17, rtz
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f16, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
orc.b x15, x16
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add.uw x14, x14, x15
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x14, dyn
csrrs x15, fflags, x0
sh1add.uw x15, x13, x14
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sra x19, x13, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsqrt.d f20, f17, rne
csrrs x14, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
minu x20, x15, x20
fleq.d x19, f13, f17
csrrs x15, fflags, x0
div x16, x17, x14
li x18, 0 # SDModel boundary_value: integer boundary operand
bclr x16, x18, x17
fmaxm.s f20, f19, f17
csrrs x17, fflags, x0
froundnx.d f18, f13, rup
csrrs x17, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x19, x13, 25
li x10, 2415919057
amoadd.d.aq x13, x20, (x10)
divw x14, x14, x19
fli.s f13, 3.0
csrrs x17, fflags, x0
fence.tso
fence.i
subw x13, x15, x17
fsqrt.d f20, f15, dyn
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f20, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919055
amoadd.d.aqrl x18, x17, (x10)
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x13, 0(sp)
li x11, 2415919050
fsw f17, 12(x11)
csrrs x14, fflags, x0
rem x19, x15, x19
li x12, 2415919061
fld f19, 11(x12)
csrrs x16, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
sraiw x17, x14, 17
cpop x20, x17
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x16, 3(x12)
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x20, x20
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 8(x10)
sllw x14, x16, x13
c.mv x14, x14
froundnx.d f18, f19, dyn
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f18, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
add x19, x13, x17
fround.s f17, f17, rne
csrrs x14, fflags, x0
fmv.x.d x13, f14
csrrs x16, fflags, x0
fadd.s f19, f20, f14, dyn
csrrs x17, fflags, x0
slti x17, x13, 739
fmul.d f20, f20, f19, rup
csrrs x17, fflags, x0
div x18, x20, x17
fmsub.d f15, f20, f17, f17, dyn
csrrs x17, fflags, x0
addiw x19, x20, -814
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x13
csrrs x20, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.rl x16, x19, (x12)
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x18, 10(x9)
slli x15, x14, 19
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x15, x13
fcvt.d.s f20, f14
csrrs x15, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x19, dyn
csrrs x16, fflags, x0
li x12, 2415919067
amomax.w x17, x15, (x12)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x14, x13
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
srliw x19, x14, 8
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x12)
sh3add.uw x17, x20, x16
li x18, -1 # SDModel boundary_value: integer boundary operand
bset x15, x18, x18
slliw x16, x15, 11
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f18, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
and x20, x14, x17
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f13, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x20, x16, x18
lui x16, 724992
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x19, x14, x15
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x18, x15, x20
fence.i
li x8, 2415919043
c.ld x15, 16(x8)
li x14, 0 # SDModel boundary_value: integer boundary operand
sltiu x14, x14, 2002
addi x19, x17, 1155
fence.i
fence.i
addw x15, x15, x20
li x19, 1 # SDModel boundary_value: integer boundary operand
cpop x17, x19
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 6(x12)
csrrs x17, fflags, x0
li x14, 1141378652
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x19, dcsr, x14
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 15(x12)
li x19, -1 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x19, x19
fnmadd.s f13, f15, f20, f20, rdn
csrrs x14, fflags, x0
sraiw x13, x18, 25
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 3(x10)
c.addw x14, x14
li x11, 2415919043
amoadd.d x14, x19, (x11)
fmadd.s f16, f18, f15, f13, rup
csrrs x14, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
clz x19, x17
li x14, 1 # SDModel boundary_value: integer boundary operand
srliw x20, x14, 5
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x17, x14
li x15, 0 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
li x18, 1 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x18, x20
clz x13, x15
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 16(x12)
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x16, 10(x11)
binvi x16, x14, 41
fcvt.w.s x16, f13, rup
csrrs x14, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
minu x18, x17, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmul.d f17, f19, f14, rmm
csrrs x13, fflags, x0
c.addw x14, x15
max x18, x18, x14
li x11, 2415919055
amomaxu.d.aqrl x13, x18, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.d.wu f13, x16
csrrs x14, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x16, x16
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x13, x18, x15
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.rl x14, x20, (x10)
fmax.s f20, f18, f15
csrrs x13, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x16, x16, (x11)
li x10, 2415919050
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x19, x16, (x10)
bclr x19, x19, x19
divw x15, x18, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f19, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919061
lhu x17, 13(x8)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
srai x17, x18, 57
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919049
sh x15, 3(x10)
fround.d f14, f14, dyn
csrrs x14, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x16, x20
li x10, 2415919044
c.sd x15, 16(x10)
fleq.s x19, f14, f16
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x13, x13, x17
li x12, 2415919036
fsw f18, 7(x12)
csrrs x19, fflags, x0
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x19, 5(x10)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x16
csrrs x13, fflags, x0
c.addi x17, 10
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srli x15, 44
fmadd.s f17, f18, f20, f16, dyn
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x14, x14, (x11)
bext x18, x16, x17
c.addi16sp sp, 16
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 7(x11)
csrrs x17, fflags, x0
srl x20, x20, x18
c.ebreak
li x14, 0 # SDModel boundary_value: integer boundary operand
binv x15, x14, x16
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
and x14, x18, x20
c.add x20, x13
c.srli x14, 38
c.ebreak
sraw x20, x14, x15
froundnx.d f17, f16, rne
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919064
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x14, x13, (x11)
mulw x20, x13, x13
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 11(x8)
li x8, 2415919046
lh x20, 16(x8)
fminm.d f20, f20, f15
csrrs x19, fflags, x0
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x16, x19
li x13, -1 # SDModel boundary_value: integer boundary operand
mulw x16, x13, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1967383169831887340 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 6706903039481990837 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f15, f14, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.w.s x14, f17, dyn
csrrs x13, fflags, x0
mulw x15, x20, x18
fence orw, iw
slti x13, x17, -670
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x16, x20, -1838
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f18, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.and x14, x15
remu x14, x13, x17
li x12, 2415919068
amoor.d.aqrl x16, x18, (x12)
fsgnjn.s f17, f13, f17
csrrs x18, fflags, x0
li x9, 2415919053
fsw f18, 14(x9)
csrrs x20, fflags, x0
li x12, 2415919068
c.sd x13, 0(x12)
max x18, x13, x15
fcvt.s.l f16, x14, dyn
csrrs x19, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w x15, x14, (x10)
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x13
csrrs x16, fflags, x0
subw x15, x20, x13
clz x16, x17
fltq.s x14, f17, f16
csrrs x15, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x15, x14, (x12)
sltu x17, x17, x13
lui x19, 495616
fadd.d f15, f20, f19, rtz
csrrs x14, fflags, x0
fmul.d f20, f20, f19, rne
csrrs x15, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
addiw x16, x19, -1963
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.andi x15, 6
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f14, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fnmsub.s f17, f14, f19, f18, rmm
csrrs x14, fflags, x0
fsqrt.s f14, f17, rdn
csrrs x16, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x16, x19, 1948
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f18, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
clzw x18, x20
sext.b x14, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f18, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x16, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2350489434 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 787718679 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f15, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
srl x16, x20, x19
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x18, x16, (x12)
li x9, 2415919034
sb x14, 8(x9)
c.and x15, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f15, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
lui x19, 536576
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x15, x15, (x11)
fli.s f19, 1.75
csrrs x20, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x18, 16(sp)
bset x19, x13, x17
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d x19, x17, (x12)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x14, 10
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x20, x17
li x19, 0 # SDModel boundary_value: integer boundary operand
or x15, x19, x19
sra x16, x19, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f16, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x14, x18, (x11)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x20, x20, 46
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x18, x17
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x16, x15, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f19, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x19, x15
csrrsi x19, dcsr, 17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fmaxm.s f17, f20, f17
csrrs x19, fflags, x0
fsub.d f15, f14, f18, rne
csrrs x17, fflags, x0
fcvt.wu.d x14, f18, dyn
csrrs x19, fflags, x0
csrrci x20, mcause, 7
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2527741511 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1810979076 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f15, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
flt.s x20, f14, f14
csrrs x13, fflags, x0
sh3add.uw x15, x16, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919066
amomaxu.d.aq x18, x18, (x10)
c.ebreak
sraiw x19, x13, 24
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x17, x19, 44
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x14, x16, (x12)
divu x13, x20, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1705429404 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f18, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.slli x13, 4
fcvt.d.s f16, f15
csrrs x15, fflags, x0
fmaxm.d f17, f14, f19
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
srli x13, x14, 62
fcvt.l.s x15, f17, rdn
csrrs x15, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f18, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
binvi x18, x19, 11
li x13, 0 # SDModel boundary_value: integer boundary operand
sllw x16, x13, x17
fence.tso
zext.h x18, x14
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x15, rup
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srli x14, 19
li x8, 2415919065
amomax.d.aq x14, x19, (x8)
ctz x15, x14
flt.s x16, f16, f16
csrrs x20, fflags, x0
fmul.d f16, f15, f13, rdn
csrrs x16, fflags, x0
froundnx.d f18, f20, rne
csrrs x14, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x16, x17, 1456
c.li x15, -32
fcvt.s.d f13, f19, rmm
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.xor x15, x15
fcvt.lu.s x13, f16, rtz
csrrs x19, fflags, x0
bclr x20, x18, x18
fmadd.d f13, f16, f15, f19, rmm
csrrs x16, fflags, x0
li x9, 2415919057
fsd f18, 3(x9)
csrrs x15, fflags, x0
mulhsu x15, x17, x15
slli.uw x13, x13, 22
fcvt.d.lu f15, x13, dyn
csrrs x13, fflags, x0
fltq.s x13, f13, f14
csrrs x17, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sll x19, x17, x14
li x9, 2415919041
fsw f16, 13(x9)
csrrs x17, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x14, x19
fsub.d f20, f14, f19, rtz
csrrs x15, fflags, x0
slli x13, x18, 56
orc.b x17, x13
c.ebreak
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x18, 13(x11)
li x10, 2415919069
amomin.d.aq x13, x20, (x10)
li x11, 2415919048
sb x18, 2(x11)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x14, x17, x20
fence.i
slli.uw x17, x15, 51
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x14
csrrs x16, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x14, 4
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsqrt.d f18, f15, dyn
csrrs x15, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x13, x19
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x19, x13, (x9)
c.addiw x20, 23
fmaxm.s f20, f17, f15
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x14, x15, x19
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x13, x14
feq.d x17, f17, f19
csrrs x20, fflags, x0
fence iw, or
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x20, x19, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f16, f19, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsqrt.s f13, f13, dyn
csrrs x14, fflags, x0
remu x18, x20, x14
li x8, 2415919046
amoxor.w.aqrl x16, x17, (x8)
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 12(sp)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sub x13, x17, x14
fence.i
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 16(x8)
binv x16, x17, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x17, rne
csrrs x16, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f14, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
slli x14, x14, 52
xori x15, x14, 889
li x9, 2415919036
amomin.d.rl x20, x15, (x9)
fence.i
minu x16, x18, x19
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x16, x17
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x18, x20, 41
fnmsub.s f14, f18, f18, f19, rne
csrrs x20, fflags, x0
c.nop
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x18, x20
li x20, 0 # SDModel boundary_value: integer boundary operand
slli.uw x16, x20, 6
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 9(x10)
minu x13, x20, x19
fcvt.wu.d x17, f16, rdn
csrrs x14, fflags, x0
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 3(x9)
fence.i
or x17, x20, x14
li x12, 2415919039
lh x15, 6(x12)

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