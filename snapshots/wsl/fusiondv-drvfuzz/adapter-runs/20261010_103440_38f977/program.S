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
li x13, 0x9081d92f8dd7b47f
li x14, 0x5137f23d5232b46a
li x15, 0x5011611b76b7dbc2
li x16, 0xe9483e43efff44f5
li x17, 0x72472e8c980de3d8
li x18, 0xbc9478de7aaebdc6
li x19, 0x9fe22d5f3dc79480
li x20, 0x9392dd868d55a8e6
li x8, 0x889e4fd8f41b9410
fmv.d.x f13, x8
li x8, 0xc87535b00e478e30
fmv.d.x f14, x8
li x8, 0x15ce546ca37c24ca
fmv.d.x f15, x8
li x8, 0x2c1f496a017f935e
fmv.d.x f16, x8
li x8, 0x61a397510aa10ab
fmv.d.x f17, x8
li x8, 0x5af57275c86c0230
fmv.d.x f18, x8
li x8, 0x2f84089ca7b0c68e
fmv.d.x f19, x8
li x8, 0xa0da46fc9df7443a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf36da30cc23c0eed
sd x10, 0(x9)
li x10, 0x7b30345acb99ea64
sd x10, 8(x9)
li x10, 0x2ca5583039960422
sd x10, 16(x9)
li x10, 0xbf2ec17fdaa16bbb
sd x10, 24(x9)
li x10, 0xae5460ff3b622692
sd x10, 32(x9)
li x10, 0xc141c2b8f5d82b1
sd x10, 40(x9)
li x10, 0xf84c16ebae1388a3
sd x10, 48(x9)
li x10, 0x4693b8a9a4355014
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fli.d f16, 0x1.0p-16
csrrs x20, fflags, x0
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 9(x10)
csrrs x19, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x17, x19, (x12)
fence.i
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x15, x20
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x15, x18, x16
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mul x14, x13, x16
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srli x15, 19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f14, f19, f18, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f15, f13, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
srli x16, x17, 26
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f20, f15, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
orc.b x14, x20
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
max x18, x20, x18
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x16, x15, (x12)
li x19, 1 # SDModel boundary_value: integer boundary operand
orc.b x13, x19
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x15, rup
csrrs x15, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x19, x18, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f15, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x16, x14, -841
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f19, 8(x11)
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f16, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.ebreak
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpopw x17, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x13, rdn
csrrs x18, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x17, -3
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f15, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
bclr x15, x17, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f16, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sltu x18, x19, x17
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x14, x14, 6
fminm.d f15, f17, f17
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x15, x13
c.nop
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x19, x13, (x9)
li x12, 2415919064
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x16, x20, (x12)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x19, x20, (x11)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f15, f16, f14, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919064
li x18, 0 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x18, x14, (x9)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x14, x19, x15
li x17, 1 # SDModel boundary_value: integer boundary operand
mulw x18, x17, x18
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f18, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f19, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
slt x15, x17, x19
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 13(x10)
csrrs x15, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x20, x13, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f15, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x20, x20, (x10)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.and x14, x14
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x19, x13, x17
li x20, 0 # SDModel boundary_value: integer boundary operand
andi x13, x20, 1767
li x16, 1 # SDModel boundary_value: integer boundary operand
sext.b x16, x16
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x20, x14, 63
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 1(x12)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x14, x19, 29
li x12, 2415919046
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x19, x17, (x12)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x15, 24
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f17, 6(x8)
csrrs x16, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
ctzw x14, x17
fence.i
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x20, x17, x18
li x19, 1 # SDModel boundary_value: integer boundary operand
mulw x20, x19, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f19, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x18, x14, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x17, 16(sp)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x15, x15, (x8)
li x19, 1 # SDModel boundary_value: integer boundary operand
slti x15, x19, -1302
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f19, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
subw x14, x14, x19
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.aq x15, x14, (x8)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x13, x14, 5
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
binv x13, x15, x14
fleq.s x13, f19, f18
csrrs x18, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sll x18, x20, x17
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x15
csrrs x15, fflags, x0
fle.d x19, f15, f15
csrrs x13, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x13, x15
fmul.d f15, f14, f14, dyn
csrrs x17, fflags, x0
lui x13, 798720
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f13, 8(x11)
csrrs x14, fflags, x0
fminm.s f16, f13, f19
csrrs x14, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x15, x19
fleq.s x19, f19, f16
csrrs x13, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x14, x19, x19
li x15, -5569345917309453529
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x20, dscratch0, x15
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x13, x19
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x13, 16(x9)
c.lui x17, 0xfffe0
li x13, 0 # SDModel boundary_value: integer boundary operand
min x19, x13, x18
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
slt x17, x20, x14
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 11(x12)
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x20, 0(sp)
fsgnjn.d f13, f13, f13
csrrs x18, fflags, x0
c.li x19, 21
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x16, x18, x17
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x15, x13, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f13, f15, f18, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
mul x20, x19, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 8140585039079475684 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f20, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919046
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x13, x16, (x8)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x19, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x16, rmm
csrrs x20, fflags, x0
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 8(x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f18, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f15, 14(x9)
csrrs x19, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
binv x13, x19, x13
fltq.d x14, f19, f17
csrrs x13, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x13, x13, (x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f18, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f13, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x18, x16
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x19, dyn
csrrs x18, fflags, x0
fnmadd.d f15, f18, f15, f15, dyn
csrrs x16, fflags, x0
fltq.d x20, f14, f17
csrrs x16, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x19, x17, 0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x16, 2
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slt x13, x14, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f14, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence or, orw
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x14, x20, x13
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x19, x15, 21
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x14, x15, (x9)
fminm.s f19, f15, f18
csrrs x16, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x20, x17, 12
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x16, dyn
csrrs x15, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.andi x15, -30
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x15, 0(sp)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 0(x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f15, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.s x19, f18, f18
csrrs x16, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x15, x16, 57
fence.i
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x17, dyn
csrrs x15, fflags, x0
fdiv.s f15, f13, f13, rup
csrrs x20, fflags, x0
li x16, 1822143926303938808
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x14, dpc, x16
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x17, x16, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f14, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x13, 58
li x18, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x18, x14
li x20, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x20, x19
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x20, x13, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f15, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
lui x16, 339968
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x18, x16, 39
fence.tso
fence.i
csrrci x19, dscratch0, 17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f15, f17, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x20, rne
csrrs x18, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
min x15, x16, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f19, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x14, x17
li x17, 1 # SDModel boundary_value: integer boundary operand
clzw x16, x17
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x20, x19, (x12)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x19, x19, (x12)
fnmsub.d f18, f15, f15, f16, rdn
csrrs x16, fflags, x0
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x13, x15
fminm.d f17, f20, f18
csrrs x17, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
srai x13, x19, 20
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 15(x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f20, f13, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f17, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f13, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
srliw x17, x19, 4
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x14, x18, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x20, rup
csrrs x19, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x17, x13, x15
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x17
csrrs x14, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srli x14, 24
fli.s f16, 16.0
csrrs x17, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x18, x13, 1042
li x13, 1 # SDModel boundary_value: integer boundary operand
xor x15, x13, x18
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x17, x19, (x9)
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f17, f20, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d x13, x19, (x8)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srli x15, x14, 23
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x19, x17, x15
li x18, -1 # SDModel boundary_value: integer boundary operand
add x17, x18, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f17, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x14, x20, 57
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f20, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 6(x12)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
bclr x13, x14, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f18, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 14(x9)
fnmadd.d f15, f15, f16, f16, dyn
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f19, f17, f15, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x13, rdn
csrrs x17, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x17, x20, 1942
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f16, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x20, x16, (x12)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x14, dyn
csrrs x16, fflags, x0
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 1(x9)
fence ow, io
li x19, 1 # SDModel boundary_value: integer boundary operand
xori x19, x19, -1029
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x15, 11(x10)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x16, x19, -15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f19, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
c.slli x17, 49
li x18, 1 # SDModel boundary_value: integer boundary operand
sllw x15, x18, x17
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x16, x18, -2013
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 11(x11)
fltq.s x20, f13, f13
csrrs x15, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x13, 23
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x14, 1 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x15, x14, 30
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x20, x19, 37
fence orw, ir
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x18, x17, -279
li x20, 0 # SDModel boundary_value: integer boundary operand
c.addiw x20, -15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmul.s f17, f20, f20, dyn
csrrs x17, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x15, x13, x19
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srai x14, 29
li x14, -1 # SDModel boundary_value: integer boundary operand
orc.b x15, x14
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x19, x19, (x12)
fmaxm.s f17, f17, f14
csrrs x20, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x17, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x16, x17
li x19, -1 # SDModel boundary_value: integer boundary operand
ori x17, x19, -1477
li x18, 0 # SDModel boundary_value: integer boundary operand
maxu x16, x18, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f16, f15, f13, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f15, 16(x10)
csrrs x16, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x20, x16, x16
fence.i
li x19, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x19
csrrs x17, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
sraw x15, x15, x14
li x14, 1 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x19, rne
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f20, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x14, x18
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f13, 13(x12)
csrrs x17, fflags, x0
fli.d f14, 0x1.0p-16
csrrs x19, fflags, x0
fleq.d x13, f17, f16
csrrs x18, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x14, x14
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
orc.b x14, x14
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x18
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f15, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x13, dyn
csrrs x17, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x13, x15, x14
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x13, x16, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
mulhu x19, x15, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x15, x13
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x13, 5(x9)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x17, 0(x12)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f17, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x14, rtz
csrrs x16, fflags, x0
fltq.d x15, f16, f17
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f16, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x14, x19
fence.i
fence ir, iorw
li x18, 90
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x20, fcsr, x18
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f13, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x20, x15, 57
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x14, x16
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x19, x17
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x18, x13, x17
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
fence.i
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x15, rmm
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f14, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w x19, x18, (x10)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x16, x13, 16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f13, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x12, 2415919048
li x18, -1 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x18, x19, (x12)
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 11(x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f19, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f15, f18, f20, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f16, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
add.uw x18, x17, x19
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f18, 16(x12)
csrrs x14, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x15, 47
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f16, f15, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919047
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x13, x13, (x11)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x18, x13, (x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f19, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
mulhu x19, x17, x13
li x16, 1 # SDModel boundary_value: integer boundary operand
sltiu x20, x16, -637
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x15, x14
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x19, x19, (x12)
li x10, 2415919058
li x14, 0 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x14, x20, (x10)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x13, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f17, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f14, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmsub.s f20, f19, f19, f19, rmm
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f15, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fltq.d x16, f20, f18
csrrs x20, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
srlw x20, x18, x18
li x14, 1 # SDModel boundary_value: integer boundary operand
sra x20, x14, x14
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 0(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f15, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
sh2add x15, x18, x19
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x13, x15
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x14, 8(sp)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.rl x13, x15, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x16, dyn
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
minu x18, x14, x19
li x19, -1 # SDModel boundary_value: integer boundary operand
srli x20, x19, 6
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x13, 10(x9)
fence o, r
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f13, f18, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.nop
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x17, 3(x8)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.aq x16, x16, (x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x16, dyn
csrrs x15, fflags, x0
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x19, x17
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x19, rtz
csrrs x19, fflags, x0
fence.i
fence.tso
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x13, x13, 26
li x20, -1 # SDModel boundary_value: integer boundary operand
max x16, x20, x13
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x15, x18, (x10)
fence or, ow
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f18, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
srli x20, x16, 15
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x20, x14
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x14, x16, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f19, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x19, 14(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 8(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f16, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x18
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 0(x9)
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x20, x20, x16
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x15, x20, x13
li x17, 7449502735475629586
li x17, 0 # SDModel boundary_value: integer boundary operand
csrrc x16, time, x17
c.ebreak
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x18, rmm
csrrs x19, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.aq x14, x14, (x12)
li x17, 0 # SDModel boundary_value: integer boundary operand
maxu x14, x17, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f17, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 1(x9)
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x13, 3(x10)
li x20, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x20
csrrs x17, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x19, x19
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x15, x14, 20
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x15, x15, 26
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f20, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x10)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x19, x13, (x9)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
addw x20, x14, x20
c.ebreak
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x19, 15
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x19, x16
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x17, 13(x11)
li x13, 1124638680
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x13, dcsr, x13
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x16, x17
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclri x15, x19, 37
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x15, x13
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x16, x19, x17
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x16, rdn
csrrs x15, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x20, x17
li x17, -1 # SDModel boundary_value: integer boundary operand
c.addiw x17, -8
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f16, f19, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f14, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x19, x19, (x9)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x19, x17, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f13, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.aq x19, x18, (x8)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x19, x16, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 4(x12)
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x20, 15(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f13, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x19, x14, 27
fence.i
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x17, x19, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4628331175229903557 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -1674712470151410966 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f14, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x13, x15, 2
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x15, 32
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
xori x17, x15, -712
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x20, dyn
csrrs x20, fflags, x0
feq.d x14, f16, f16
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x16, x15, x13
li x10, 2415919039
li x15, -1 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x15, x16, (x10)
c.ebreak
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f17, f18, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f17, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x12)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
minu x15, x16, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f18, f17, f13, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x17, x19, x17
li x14, 1 # SDModel boundary_value: integer boundary operand
c.slli x14, 56
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srli x16, x14, 37
li x20, 0 # SDModel boundary_value: integer boundary operand
ctz x15, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f13, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x14, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f20, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 12(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f19, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x16, x19
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x15, 23
li x13, -1 # SDModel boundary_value: integer boundary operand
bexti x17, x13, 45
li x13, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x13, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f20, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f17, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x14, 8(x9)
li x18, 1 # SDModel boundary_value: integer boundary operand
min x18, x18, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f20, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x20, x13, x20
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 6(x9)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
fminm.d f20, f17, f16
csrrs x14, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
srlw x14, x14, x13
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.rl x17, x16, (x9)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x18, 12(x8)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x15, x18, (x8)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 8(sp)
li x17, -1 # SDModel boundary_value: integer boundary operand
minu x20, x17, x18
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x14, 8(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f18, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slti x15, x14, -1582
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x15, x19
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x13, x16
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f13, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctzw x15, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
fminm.s f20, f17, f15
csrrs x13, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
minu x19, x19, x20
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 8(sp)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srli x13, 12
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1998119426 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 226430671 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f14, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x17, 0(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f18, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x14, 14
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binv x16, x17, x19
fltq.d x13, f19, f19
csrrs x13, fflags, x0
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 4(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
mulw x15, x14, x16
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x14, x15, (x9)
fmaxm.s f14, f19, f17
csrrs x20, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x15, x16, 14
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srli x14, 40
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f18, f20, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f13, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x20, x15, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f20, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x20, x13, x18
fli.d f20, 0x1.0p-8
csrrs x20, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x20, x16, x18
fleq.s x13, f17, f17
csrrs x15, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x18, rmm
csrrs x19, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x15, x19, 20
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x16, x15, x13
li x19, 0 # SDModel boundary_value: integer boundary operand
addi x16, x19, -1044
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x17, x17, (x11)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x17, x19, 32
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x17, x15, (x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x16, 26
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f15, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
slt x19, x13, x20
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f16, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x8)
fence.i
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
min x16, x16, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f14, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
bext x13, x14, x16
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slt x16, x14, x16
fminm.d f17, f20, f19
csrrs x19, fflags, x0
fleq.d x14, f20, f18
csrrs x16, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
and x13, x19, x20
csrrsi x13, mscratch, 18
li x16, 0 # SDModel boundary_value: integer boundary operand
bset x17, x16, x20
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f16, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fadd.s f13, f15, f15, rne
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x15
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f14, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srli x13, 11
li x20, 0 # SDModel boundary_value: integer boundary operand
sh3add x18, x20, x13
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x19, x16, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f19, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
or x19, x17, x18
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x13, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.lui x15, 0xffff3
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f20, f17, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
sraw x14, x18, x19
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x18, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f15, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
mulhu x14, x20, x15
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x13, x19
li x13, 0 # SDModel boundary_value: integer boundary operand
sltu x15, x13, x17
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x19, 13(x12)
c.lui x20, 0x4
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x20, x18, (x10)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x18, x14, (x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f20, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x16, x13, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f14, f13, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x18, dyn
csrrs x15, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x13, x13, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f17, f14, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
c.slli x16, 33
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 11(x9)
csrrs x13, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x16, x18, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f15, f18, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x16, x19
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x13, x17, (x10)
li x11, 2415919068
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x17, x15, (x11)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x13, x19, x16
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x17, x18, (x10)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x19, x13, (x11)
li x20, -1 # SDModel boundary_value: integer boundary operand
sraiw x17, x20, 27
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 16(x9)
csrrs x18, fflags, x0
c.lui x14, 0x1e
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x18, -21
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x20
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f17, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x13, x13
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x16, x14, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f16, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x16, 0(x12)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x15, -32
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x13, x14
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x20, x18, (x9)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x13, x17
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x13, x16, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 8596698666824587884
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x17, dpc, x13
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 16(x8)
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 4(x8)
fnmsub.d f19, f13, f17, f17, rdn
csrrs x20, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x16, x19, 9
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 0(sp)
fence.tso
fence.i
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x19
csrrs x19, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
cpopw x19, x13
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x18, x18
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f20, f18, f19, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x15, x16, 1057
fli.s f13, 0.25
csrrs x13, fflags, x0
c.ebreak
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f13, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x20, x17
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x18, x18, (x11)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x13, 16(sp)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slli x20, x18, 26
li x14, -1 # SDModel boundary_value: integer boundary operand
zext.h x13, x14
li x17, -1 # SDModel boundary_value: integer boundary operand
binv x13, x17, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f18, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x14, x14, x19
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x15, x13, -472
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f18, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x14, dyn
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x18, x14, 19
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x17, x14, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f13, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
c.nop
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x14, 4(x9)
fence irw, irw
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 11(x12)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x18, x18, x13
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 5(x11)
fence.i
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x20, x20
csrrci x15, time, 1
li x19, 0 # SDModel boundary_value: integer boundary operand
bseti x15, x19, 20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 345870752 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 388738466 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f17, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919063
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x15, x14, (x9)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x14, x15
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x15, 7(x11)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x15, x18, -1329
fence w, ior
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addiw x14, 21
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
xori x18, x18, 695
li x16, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x16, x15
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x19, x18
fminm.d f14, f18, f15
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
bclri x17, x13, 40
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x20, dyn
csrrs x20, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add x17, x17, x19
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x15, rmm
csrrs x17, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x15, x16, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f18, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x14
csrrs x16, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
binvi x17, x19, 12
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f16, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x17, x15, 1803
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x14, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 5(x11)
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f19, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 12(sp)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctzw x15, x17
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x16, x16
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f16, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srai x13, 52
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x20
csrrs x13, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 0(x10)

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