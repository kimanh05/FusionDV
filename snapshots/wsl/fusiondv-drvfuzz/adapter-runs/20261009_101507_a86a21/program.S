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
li x13, 0x9a44c10e05b87b10
li x14, 0xa5b076abe84a9101
li x15, 0xedc98b1f2fdf3709
li x16, 0x6e8beeb6d8c5c582
li x17, 0x939afcbdc15fb0ea
li x18, 0xeebe64c547c69811
li x19, 0xf9bd9350bf80b44c
li x20, 0x42b8983c5b88f344
li x8, 0xe20058cf3065bd50
fmv.d.x f13, x8
li x8, 0x7e53e753916778a1
fmv.d.x f14, x8
li x8, 0x133106f15dbdc813
fmv.d.x f15, x8
li x8, 0x520cc23e540b5cf1
fmv.d.x f16, x8
li x8, 0xd0d9519f76cdddcc
fmv.d.x f17, x8
li x8, 0x2e7f3b29a594312d
fmv.d.x f18, x8
li x8, 0x8cc3a48a5e10c8d5
fmv.d.x f19, x8
li x8, 0x8d112e9b19183f29
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5c26df70f407ffd
sd x10, 0(x9)
li x10, 0x5c7859584b39ad4f
sd x10, 8(x9)
li x10, 0xbe0bc12adadd490e
sd x10, 16(x9)
li x10, 0x304986b6e438f060
sd x10, 24(x9)
li x10, 0x9a82104523adc49
sd x10, 32(x9)
li x10, 0x28fb5bae9961ca5c
sd x10, 40(x9)
li x10, 0xc43d95e921f3582
sd x10, 48(x9)
li x10, 0x287d3b8f8f3950c4
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x17, x15, x14
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x17, 5(x11)
li x14, 0 # SDModel boundary_value: integer boundary operand
min x18, x14, x14
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x14, 12(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x15, rne
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.andi x15, -15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f17, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x18, x16, x15
li x14, 0 # SDModel boundary_value: integer boundary operand
c.and x14, x14
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x18, x19, 45
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x15, x14, 6
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 3(x8)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x15, x17, 32
li x11, 2415919033
li x13, 1 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x13, x17, (x11)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x17, x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.nop
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x15, 7
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x17
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
orc.b x15, x14
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x15, x13, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f20, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.or x13, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f15, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x13, dyn
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x15, x20, (x12)
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x18, x20
li x20, -1 # SDModel boundary_value: integer boundary operand
sll x15, x20, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmadd.s f13, f20, f15, f15, dyn
csrrs x17, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
xori x19, x17, -1216
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x18, x17, 54
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 16(x8)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x19, x14, x18
fleq.d x19, f13, f13
csrrs x20, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x15, x13, (x12)
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x17, 12(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f16, f17, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x16, x19, 8
fence.tso
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x19, x19
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x18, x18, 60
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x18, dyn
csrrs x19, fflags, x0
fli.d f16, 4.0
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f16, f15, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x13, x18, x15
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 3(x9)
csrrs x15, fflags, x0
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x20, x13
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x14, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f16, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.andi x14, 14
fence.i
c.lui x17, 0xa
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x16, x14
fsgnj.s f20, f15, f15
csrrs x18, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 8(x11)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x18, x18, 21
li x15, 0 # SDModel boundary_value: integer boundary operand
sra x19, x15, x15
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x16, 4(sp)
fmsub.d f13, f19, f17, f17, rmm
csrrs x17, fflags, x0
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 11(x11)
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 12(sp)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x15, x20, -95
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f13, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x14, x16, x18
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x13, rmm
csrrs x19, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x17, x16, 1916
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f16, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3729341488 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 105453056 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f16, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x15, x13, -1587
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x14, rup
csrrs x16, fflags, x0
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x14, 20
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srai x13, x17, 46
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f15, f18, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x13, x16
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x15, x18, 1771
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 4(x8)
csrrs x20, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x14, x18, x18
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x16, x14, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f16, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x14, x13, x13
li x16, 1 # SDModel boundary_value: integer boundary operand
slti x14, x16, 1997
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x17
csrrs x20, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x19, rup
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
andi x14, x14, -1939
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 5(x9)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.aq x19, x16, (x11)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
add x19, x14, x18
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w x14, x20, (x8)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x19, x20, 21
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x16, x13, 0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x13, x16, (x8)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
max x19, x17, x20
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
c.lui x18, 0xfffff
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x20, x14, 8
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sra x18, x17, x17
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x17, rtz
csrrs x17, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
c.addi x18, -4
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x17, x19, (x8)
fence ior, irw
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
srliw x18, x18, 12
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
subw x15, x15, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f17, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x18, x15, x20
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x18
csrrs x13, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x18, 27
li x15, -1 # SDModel boundary_value: integer boundary operand
cpopw x17, x15
li x9, 2415919046
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x13, x13, (x9)
li x20, -1 # SDModel boundary_value: integer boundary operand
sh1add x18, x20, x18
li x9, 2415919068
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x17, x15, (x9)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x19, x13
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x16, x13, x15
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x19, 14(x9)
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x16, rne
csrrs x15, fflags, x0
fsgnj.s f17, f16, f16
csrrs x15, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x20, 8(sp)
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 7(x12)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
min x13, x13, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f17, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x20, x13, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x15, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x16, 14(x12)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x20, rdn
csrrs x13, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x17, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x17
csrrs x15, fflags, x0
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x15, x14
csrrci x15, mscratch, 19
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x16, x14, x17
li x9, 2415919052
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x18, x14, (x9)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x16, x20, -1454
c.li x17, -27
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f20, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f14, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f17, f14, f19, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmaxm.s f18, f14, f15
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f13, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f15, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x14, 9
li x20, -1 # SDModel boundary_value: integer boundary operand
sext.b x13, x20
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x14, x14, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x19, x15, (x10)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 16(sp)
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
cpopw x19, x13
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x14, x13
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 11(x9)
fltq.d x13, f13, f18
csrrs x15, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x20, x19, x14
lui x15, 466944
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x16, x15, -1450
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f17, f13, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x13, x13, 687
fsgnjn.s f13, f20, f20
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f14, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x14, rdn
csrrs x19, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x13, x17, (x11)
li x17, 1 # SDModel boundary_value: integer boundary operand
slliw x17, x17, 3
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x14, rdn
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f19, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f17, 2(x9)
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f15, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.li x17, 26
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f13, f15, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x14, x18, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f19, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sraw x18, x16, x14
fence.i
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x19, x18
fence.tso
fence.i
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sub x18, x15, x19
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 5(x11)
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f18, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.ebreak
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f13, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x15, 1(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f20, 9(x11)
csrrs x19, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
max x14, x18, x17
li x14, 1 # SDModel boundary_value: integer boundary operand
slli.uw x17, x14, 21
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x13, 0(x12)
fence.i
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x15, x19, x19
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
fminm.d f17, f17, f15
csrrs x18, fflags, x0
fleq.d x17, f13, f15
csrrs x16, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
sh2add x17, x14, x16
li x14, -1 # SDModel boundary_value: integer boundary operand
zext.h x15, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x20, x15
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fltq.s x18, f14, f17
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1402911450418480693 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -620770314696680839 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f18, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sraw x18, x13, x19
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x19, 8(sp)
li x12, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x14, 13(x12)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x20, x20
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpop x17, x19
li x14, 1 # SDModel boundary_value: integer boundary operand
sh1add x15, x14, x14
li x16, 0 # SDModel boundary_value: integer boundary operand
srliw x18, x16, 14
li x15, -1 # SDModel boundary_value: integer boundary operand
sext.h x16, x15
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x16, x19, x14
fsgnjx.d f19, f16, f16
csrrs x20, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x17, x13, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f20, f18, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x15, dyn
csrrs x15, fflags, x0
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x16, 4(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmaxm.s f16, f19, f14
csrrs x15, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 8(sp)
li x11, 2415919062
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x14, x17, (x11)
li x15, 0 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x12, 2415919050
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x20, x20, (x12)
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
bset x13, x20, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f14, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x14
csrrs x19, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x14, -30
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x19, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f18, f17, f14, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x15, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f16, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x16, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f19, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x17, 1(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x14, x17, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x14, x19, (x12)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x19, x20, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x19, x15, -17
li x14, -1 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x14, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f13, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x19, 13(x11)
li x13, 0 # SDModel boundary_value: integer boundary operand
mulhu x18, x13, x17
li x18, 0 # SDModel boundary_value: integer boundary operand
srliw x15, x18, 2
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f20, 13(x9)
csrrs x14, fflags, x0
li x8, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 2(x8)
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f19, 4(x11)
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x20, x14
li x19, 1 # SDModel boundary_value: integer boundary operand
mulhsu x14, x19, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x17, x15, x13
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x16, 10(x9)
li x12, 2415919059
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x16, x18, (x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f19, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f18, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sext.h x18, x19
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x16, x14, x13
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x20, x14, 30
feq.d x13, f17, f17
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f17, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.ebreak
li x14, -1 # SDModel boundary_value: integer boundary operand
mulhsu x19, x14, x14
li x15, 1 # SDModel boundary_value: integer boundary operand
srai x19, x15, 26
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 12(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f19, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x20, rdn
csrrs x16, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x19, 12
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclri x18, x19, 11
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x18, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f17, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x15, 20
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x16, x16, x16
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 4(x12)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x15, x20, x13
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x15, x17, x14
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x18, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f15, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x18, x13
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f17, f18, f13, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x15, x13
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f20, 7(x8)
csrrs x15, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x20, rmm
csrrs x17, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 8(sp)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x18, x19, x20
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x20, x15, x14
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x13, x17, (x11)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x14, x15, (x11)
li x18, -1 # SDModel boundary_value: integer boundary operand
slti x13, x18, 421
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f17, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f15, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f19, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919040
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x18, x14, (x12)
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 16(x8)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x16, x17, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f14, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f16, f20, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f15, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.rl x18, x16, (x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f13, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f19, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.s f20, f20, f14
csrrs x15, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x19, x13, (x11)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.b x18, x18
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x13, x14
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 8(x9)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f16, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 4(x8)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x14, x16, -552
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 9(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f20, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
sh1add x13, x18, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f19, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x18, rmm
csrrs x20, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
addi x14, x18, 1386
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x15, x13
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x20, x20, (x10)
li x14, 1 # SDModel boundary_value: integer boundary operand
sllw x17, x14, x19
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x17, 9(x9)
fminm.s f13, f15, f17
csrrs x13, fflags, x0
fli.d f17, 1.75
csrrs x14, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x20, x14, (x8)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x19, x14
fltq.s x20, f20, f18
csrrs x14, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x17, x13, x18
lui x16, 0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x16, x19
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sra x14, x17, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f16, f14, f17, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x16, x19, 13
c.nop
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
orc.b x19, x14
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x14, x13, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f13, f18, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f20, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
bset x18, x16, x15
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f20, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
zext.h x15, x13
li x19, 1 # SDModel boundary_value: integer boundary operand
binvi x19, x19, 14
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
xor x15, x16, x20
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x19, x19, (x8)
li x19, -1 # SDModel boundary_value: integer boundary operand
bext x13, x19, x19
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x20, x20, (x9)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addiw x14, -31
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f16, f19, f15, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x14, x20, -1837
li x14, 1 # SDModel boundary_value: integer boundary operand
bset x13, x14, x13
li x20, 1 # SDModel boundary_value: integer boundary operand
xori x13, x20, -391
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 0(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f14, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x13, 12(x8)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x15, x17, 1480
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.rl x19, x14, (x8)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x19, x15, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f14, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f20, f13, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
mul x19, x14, x16
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x17, x19, 0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x13, dyn
csrrs x19, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x20, dyn
csrrs x18, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x18, 8(sp)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x14, x18, (x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f17, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x20, x15, (x10)
fltq.d x13, f18, f13
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f13, f16, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x14, x20
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x14, 51
c.nop
li x15, 1 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f19, 15(x11)
csrrs x18, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x14, rne
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f18, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x14, x17
li x14, 1 # SDModel boundary_value: integer boundary operand
binvi x15, x14, 8
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 7(x11)
csrrs x13, fflags, x0
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x13, 8(x11)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x15, x16, (x9)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x13, 11
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x13, x19, x13
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x15, 18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x13, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f18, f20, f19, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmsub.s f18, f18, f16, f16, rtz
csrrs x20, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x19
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f18, f20, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
bset x15, x16, x18
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x16, x20
li x17, -1 # SDModel boundary_value: integer boundary operand
slti x18, x17, -783
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f15, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.d f20, f16, f18
csrrs x16, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 4(sp)
li x14, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x14, x19
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x14, rdn
csrrs x15, fflags, x0
li x11, 2415919066
li x15, 0 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x15, x13, (x11)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x19, x20, 0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x19, x13, x13
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x13, x16
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x18, x15
li x13, -1 # SDModel boundary_value: integer boundary operand
sll x18, x13, x20
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x17, x16
li x17, 0 # SDModel boundary_value: integer boundary operand
srlw x19, x17, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x17, x17, 12
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f20, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f20, f19, f15, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrwi x13, fcsr, 24
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f15, f14, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.d f16, f14, f14
csrrs x18, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f14, f15, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 0(sp)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f14, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
fli.d f20, 128.0
csrrs x18, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
srai x17, x20, 39
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.aq x16, x17, (x11)
c.li x16, -28
fence.tso
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 0(x10)
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f16, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 8(sp)
li x10, 2415919048
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x19, x13, (x10)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 8(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f15, f13, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
mulw x19, x14, x20
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 15(x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f16, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
srli x13, x17, 55
li x13, 0 # SDModel boundary_value: integer boundary operand
sext.b x14, x13
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x20, 0(x12)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
subw x19, x18, x13
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x17, x19, 2
li x17, 1 # SDModel boundary_value: integer boundary operand
sh3add x13, x17, x16
li x17, 0 # SDModel boundary_value: integer boundary operand
bclri x17, x17, 5
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x13, x20, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
mulh x13, x14, x19
li x17, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x17, x16
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x14, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f18, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x16, x16
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 0(sp)
li x17, 1 # SDModel boundary_value: integer boundary operand
srl x14, x17, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.ebreak
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x16, x17, (x8)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x18, x14, x18
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x13, x20, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f17, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919049
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x15, x15, (x9)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x17, 59
fminm.s f17, f16, f16
csrrs x14, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
subw x20, x18, x16
li x9, 2415919070
li x15, 1 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x15, x18, (x9)
li x20, -1 # SDModel boundary_value: integer boundary operand
cpopw x17, x20
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x14, x13
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
slti x13, x14, 440
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x13, x17, 5
li x18, 1 # SDModel boundary_value: integer boundary operand
sub x20, x18, x15
li x14, -1 # SDModel boundary_value: integer boundary operand
sh2add x19, x14, x16
li x14, 6215326191564600618
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x19, mscratch, x14
fsub.d f16, f16, f16, dyn
csrrs x18, fflags, x0
li x12, 2415919040
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x18, x16, (x12)
li x13, 1 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x18, x17
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x13, x15, 49
li x19, 0 # SDModel boundary_value: integer boundary operand
srlw x17, x19, x17
li x10, 2415919062
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x15, x13, (x10)
fltq.d x20, f19, f20
csrrs x16, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x13, x19, 61
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x14, x17, x13
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x13, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.rl x17, x18, (x9)
fence.i
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x19, x18, (x12)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
ori x20, x14, -860
fmaxm.d f13, f13, f16
csrrs x18, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
addi x13, x18, -1737
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x16, x15, (x9)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x13
csrrs x15, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
or x17, x19, x14
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x18, x16, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f16, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x12)
li x16, 0 # SDModel boundary_value: integer boundary operand
addw x19, x16, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 2(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srli x15, 34
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f19, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x14
csrrs x13, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
min x15, x20, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f17, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f17, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x19, x14
li x18, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x18, x17
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x17, x19, x16
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x18, x15
li x14, -1 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f19, f13, f16, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f13, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f15, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
and x16, x13, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f15, f16, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 6(x9)
fle.d x13, f19, f19
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f13, f17, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x18, 1 # SDModel boundary_value: integer boundary operand
cpop x16, x18
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x17, dyn
csrrs x17, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
min x17, x18, x13
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 9(x8)
li x19, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x19, x14
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x18, 3(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
bclr x14, x17, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f17, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 11(x11)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x17, x16
li x15, 1 # SDModel boundary_value: integer boundary operand
c.or x14, x15
c.ebreak
c.ebreak
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x14, x16, x18
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x19, x20, x18
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x18, x18, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f20, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f14, 15(x10)
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.lui x15, 0x1c
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 8(x11)
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2285894920 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2657323853 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f19, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x17, x16, x20
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x13, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f20, f13, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f19, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f14, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
slli x18, x19, 26
fence.tso
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f17, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f16, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x15, x15
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x16, x15, 891
fmaxm.s f16, f15, f19
csrrs x19, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x14, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f20, f17, f13, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
bset x15, x14, x20
li x20, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x20, x16
fmaxm.s f19, f20, f13
csrrs x19, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x16, -1 # SDModel boundary_value: integer boundary operand
sllw x16, x16, x18
li x8, 2415919066
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x15, x20, (x8)
fmaxm.d f14, f17, f15
csrrs x20, fflags, x0
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 9(x12)
li x15, 1 # SDModel boundary_value: integer boundary operand
sraw x16, x15, x13
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x19, x16, x20
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x20, x16, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f14, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x13, 55
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x19, 12(sp)
li x13, 1 # SDModel boundary_value: integer boundary operand
sub x17, x13, x15
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 10(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f13, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence irw, irw
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.rl x18, x13, (x9)
li x12, 2415919034
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x19, x19, (x12)
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x19, 14(x10)
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 14(x8)
li x16, 0 # SDModel boundary_value: integer boundary operand
sub x18, x16, x20
li x9, 2415919039
li x15, 1 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x15, x20, (x9)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x13, x15, x18
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 13(x8)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
fli.s f18, 2.0
csrrs x15, fflags, x0
li x12, 2415919052
li x16, 1 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x16, x20, (x12)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f20, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmaxm.s f13, f18, f18
csrrs x19, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x15, x15, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f17, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x16, 16(sp)
fence.i
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x15, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f13, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
slt x18, x17, x17
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 13(x10)
csrrs x18, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x13, x19, 48
fmul.d f20, f16, f16, rne
csrrs x17, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x18, -1 # SDModel boundary_value: integer boundary operand
slliw x15, x18, 30
li x15, -1 # SDModel boundary_value: integer boundary operand
andi x15, x15, -1352
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x15, x15, 55
li x18, 1 # SDModel boundary_value: integer boundary operand
sub x13, x18, x13
li x8, 2415919063
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x18, x13, (x8)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
ctzw x14, x16
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x14
csrrs x16, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x16, x19, (x12)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x14, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f18, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f20, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 10(x12)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x15, x13, 12
csrrwi x16, instret, 9
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x15, x17, x20
fleq.d x18, f17, f15
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f15, f17, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x15, x15, (x11)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x16, x18, x16
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x16, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f16, rdn # Post data-sensitive cleanup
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