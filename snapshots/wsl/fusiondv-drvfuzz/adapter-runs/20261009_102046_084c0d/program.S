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
li x13, 0x130b76448ad43240
li x14, 0x81aafc76d0b28fa0
li x15, 0x958b5982a8f4ac32
li x16, 0x75fee172671c5472
li x17, 0x68c18af504000223
li x18, 0x6be750bdcbaf56e6
li x19, 0x71e82679f015964f
li x20, 0x5f44fff6b348eaa9
li x8, 0x4fc67354390a2ecc
fmv.d.x f13, x8
li x8, 0xf089495e1dc3a17b
fmv.d.x f14, x8
li x8, 0x1ad0674f9ddf5390
fmv.d.x f15, x8
li x8, 0xb6f8df3d0113af9b
fmv.d.x f16, x8
li x8, 0xb29a47c0ed7bef4f
fmv.d.x f17, x8
li x8, 0x66240df5a26bb95b
fmv.d.x f18, x8
li x8, 0x521bc70aaa688083
fmv.d.x f19, x8
li x8, 0xe76d214004752fb5
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xdecde6d8216ed2eb
sd x10, 0(x9)
li x10, 0x8fdda8248d798540
sd x10, 8(x9)
li x10, 0x18e932c31798a60e
sd x10, 16(x9)
li x10, 0x1a20a993774eb813
sd x10, 24(x9)
li x10, 0xefe15f7c7c34cff1
sd x10, 32(x9)
li x10, 0x24848dc397d2b4af
sd x10, 40(x9)
li x10, 0x80fcd7f34b05dc31
sd x10, 48(x9)
li x10, 0xd421a746a395b18d
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f15, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919042
c.swsp x16, 4(sp)
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x15, x13
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x13, 13
fsgnjx.d f18, f14, f19
csrrs x18, fflags, x0
fcvt.wu.s x20, f14, dyn
csrrs x20, fflags, x0
c.addw x15, x13
li x9, 2415919071
amomin.d x17, x18, (x9)
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x16, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f19, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
add x17, x16, x19
fadd.s f13, f14, f16, dyn
csrrs x14, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clzw x17, x13
rem x14, x13, x16
fmax.d f14, f19, f15
csrrs x15, fflags, x0
fence.tso
li x11, 2415919036
amoadd.w.rl x13, x19, (x11)
cpopw x17, x18
fle.s x18, f20, f13
csrrs x13, fflags, x0
srai x14, x14, 37
li x12, 2415919050
amoadd.d.aq x18, x20, (x12)
c.sub x13, x13
clz x19, x15
fmin.s f17, f18, f14
csrrs x20, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
addi x17, x20, 158
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f20, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.sub x13, x14
fmax.s f13, f15, f20
csrrs x13, fflags, x0
slli x19, x19, 52
fmul.d f14, f16, f14, dyn
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f13, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 0(x12)
csrrs x19, fflags, x0
divw x17, x14, x20
fround.d f13, f17, dyn
csrrs x19, fflags, x0
slliw x19, x19, 18
c.add x16, x13
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 5(x11)
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919052
lwu x16, 14(x12)
fence.i
li x8, 2415919051
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x19, x13, (x8)
xor x20, x16, x20
fence.i
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 12(x12)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binvi x14, x14, 2
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x18, x15, x19
remu x15, x16, x14
sh1add x18, x16, x17
li x2, 2415919039
c.ldsp x20, 16(sp)
ctz x15, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f18, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.xor x14, x13
li x10, 2415919047
amomaxu.d.aqrl x18, x14, (x10)
rem x17, x15, x15
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x14, 31
li x14, 1 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x13, x19, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fadd.s f14, f15, f14, rdn
csrrs x19, fflags, x0
sltu x20, x16, x15
fround.s f16, f17, rne
csrrs x17, fflags, x0
li x11, 2415919064
amoxor.w.aq x13, x16, (x11)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x17, x19, x20
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x13, x18, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f13, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.tso
fmadd.d f15, f14, f19, f19, dyn
csrrs x13, fflags, x0
mulhsu x18, x20, x18
fence io, ior
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f15, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
min x16, x16, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 7(x10)
csrrs x16, fflags, x0
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 10(x10)
li x11, 2415919054
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x14, x20, (x11)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x13, x17, (x10)
binv x15, x15, x20
li x9, 2415919044
li x20, 1 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x20, x17, (x9)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x13
csrrs x17, fflags, x0
li x9, 2415919042
amoxor.w x14, x20, (x9)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x19, x18, x16
remuw x20, x17, x19
fsgnjn.s f18, f13, f15
csrrs x14, fflags, x0
li x9, 2415919062
amomax.w.aq x16, x16, (x9)
c.lui x19, 0xe
fltq.d x19, f14, f14
csrrs x13, fflags, x0
sra x15, x13, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f16, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnjn.s f19, f14, f14
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 633918747700639266 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f20, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fcvt.lu.d x20, f13, dyn
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srai x15, 20
srl x19, x20, x16
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x15, x18, x14
remu x18, x16, x19
fence.tso
li x10, 2415919038
lh x16, 5(x10)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x14, x18, x19
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x19, x15, 1447
fsgnjx.s f19, f16, f18
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f20, f18, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
and x14, x14, x19
c.nop
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x9, 2415919036
c.ld x13, 16(x9)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x15, x17, x19
fcvt.s.wu f20, x13, rtz
csrrs x15, fflags, x0
fadd.s f16, f15, f18, dyn
csrrs x17, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x18, x20, 51
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 12(x8)
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x19, 3(x11)
fence.i
fcvt.l.s x19, f20, dyn
csrrs x20, fflags, x0
divw x16, x17, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f14, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
slli x14, x17, 27
fle.d x19, f20, f14
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f18, f17, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fle.s x15, f13, f13
csrrs x16, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
orc.b x19, x18
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x20, x14, 683
mulh x16, x18, x13
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 12(x11)
csrrs x19, fflags, x0
fli.d f16, 0x1.0p-4
csrrs x15, fflags, x0
c.li x14, -15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f17, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmul.d f15, f15, f19, rtz
csrrs x20, fflags, x0
li x12, 2415919068
lb x17, 14(x12)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x20, x20, (x10)
or x16, x17, x17
c.srai x13, 60
fence orw, ior
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x19, x17, x20
fminm.s f18, f17, f19
csrrs x13, fflags, x0
fence.i
sh3add.uw x16, x20, x19
li x11, 2415919065
amomin.d.aq x18, x13, (x11)
csrrwi x18, mcause, 30
csrrsi x19, frm, 31
fsub.s f18, f14, f16, dyn
csrrs x17, fflags, x0
fence.i
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x17, x14, x18
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x17, x16, 18
andi x16, x20, 1657
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 7(x12)
fmaxm.d f20, f16, f18
csrrs x20, fflags, x0
fli.d f19, 0x1.0p-4
csrrs x20, fflags, x0
srl x13, x20, x19
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x15, x13, (x9)
fcvt.s.d f13, f17, rmm
csrrs x16, fflags, x0
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 13(x10)
li x18, 0 # SDModel boundary_value: integer boundary operand
binvi x18, x18, 63
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f16, 13(x10)
csrrs x17, fflags, x0
li x11, 2415919034
amoand.d.aq x18, x20, (x11)
li x15, 1 # SDModel boundary_value: integer boundary operand
sh3add.uw x17, x15, x20
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x20, x20, x17
bseti x17, x19, 31
xor x19, x13, x14
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x8, 2415919066
amoswap.d.aqrl x20, x13, (x8)
fround.d f17, f16, rup
csrrs x20, fflags, x0
fminm.d f16, f20, f16
csrrs x16, fflags, x0
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 2(x12)
fmsub.d f16, f17, f19, f19, rmm
csrrs x20, fflags, x0
srl x20, x17, x19
fle.s x16, f20, f15
csrrs x16, fflags, x0
fminm.s f17, f18, f19
csrrs x20, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
or x15, x20, x13
fence ow, iow
sraw x16, x19, x17
fcvt.d.s f19, f19
csrrs x19, fflags, x0
sub x18, x14, x15
ctz x13, x15
fmv.x.w x13, f13
csrrs x15, fflags, x0
fdiv.d f17, f13, f19, rdn
csrrs x14, fflags, x0
fence.i
fnmsub.s f16, f14, f17, f20, rtz
csrrs x14, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x14, x18, (x12)
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x13, 11(x9)
xori x19, x20, -1199
li x8, 2415919054
c.sw x13, 16(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f17, f16, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnj.s f13, f15, f16
csrrs x18, fflags, x0
fcvt.wu.d x18, f19, dyn
csrrs x20, fflags, x0
fmadd.d f13, f13, f15, f20, rne
csrrs x17, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
mul x19, x14, x19
bext x19, x15, x15
c.srli x14, 62
and x17, x17, x20
fcvt.s.l f18, x18, rtz
csrrs x18, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sh1add x18, x19, x15
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x15, x19
c.subw x14, x13
fsqrt.d f13, f19, dyn
csrrs x18, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x15
csrrs x14, fflags, x0
binvi x14, x20, 32
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x14, x17, x20
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
slli.uw x19, x13, 7
fcvt.lu.s x16, f18, dyn
csrrs x18, fflags, x0
fcvt.lu.d x15, f16, rup
csrrs x14, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x17, x19
li x8, 2415919047
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x14, x14, (x8)
divw x17, x14, x17
fmadd.d f17, f15, f19, f13, rup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f17, f13, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 0(x9)
li x18, 0 # SDModel boundary_value: integer boundary operand
binvi x16, x18, 38
li x16, -1 # SDModel boundary_value: integer boundary operand
addi x13, x16, -660
fence.tso
fcvt.d.l f15, x14, dyn
csrrs x18, fflags, x0
slli.uw x19, x18, 62
c.addi x18, 31
fcvt.d.w f13, x18
csrrs x13, fflags, x0
c.or x14, x15
fcvt.l.d x18, f13, dyn
csrrs x19, fflags, x0
c.ebreak
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f13, f19, f18, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x16, 16(sp)
cpop x16, x19
slli x16, x17, 49
li x12, 2415919054
amominu.w.aqrl x18, x19, (x12)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x13, x13, 803
fle.s x18, f18, f15
csrrs x16, fflags, x0
fmadd.d f18, f19, f19, f13, rdn
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f16, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 6(x8)
sltiu x16, x15, 1447
div x16, x17, x13
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x17, x13, -8
sh3add.uw x18, x18, x13
sraw x19, x20, x19
fli.s f14, -1.0
csrrs x15, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
mul x18, x20, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f15, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x19, x13
li x2, 2415919068
c.lwsp x17, 16(sp)
mulhsu x13, x15, x15
fmv.w.x f17, x20
csrrs x18, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
add.uw x20, x17, x14
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x20, rmm
csrrs x18, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x18, x17, x13
bset x13, x16, x16
fence.i
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sub x18, x17, x15
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 10(x9)
slli.uw x17, x13, 10
fence.tso
li x11, 2415919053
lb x14, 9(x11)
c.lui x13, 0x10
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 8(sp)
li x12, 2415919056
amomin.w.aqrl x16, x17, (x12)
feq.s x20, f14, f19
csrrs x15, fflags, x0
li x16, 2
li x16, 1 # SDModel boundary_value: integer boundary operand
csrrc x14, frm, x16
fcvt.s.d f14, f15, rtz
csrrs x13, fflags, x0
divw x16, x16, x17
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x20, x13, 1029
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x19, x16, x16
slli x18, x15, 52
li x14, 0 # SDModel boundary_value: integer boundary operand
min x15, x14, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f16, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x20, -1 # SDModel boundary_value: integer boundary operand
sraw x17, x20, x18
clz x13, x20
li x20, 1 # SDModel boundary_value: integer boundary operand
sra x14, x20, x14
fli.d f13, 0.25
csrrs x17, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x16, x20, -1023
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f16, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x13, x19
fcvt.d.s f13, f18
csrrs x19, fflags, x0
srai x19, x14, 47
fleq.s x13, f15, f13
csrrs x18, fflags, x0
fmul.s f16, f19, f17, dyn
csrrs x17, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x17, x20, x14
li x10, 2415919044
amoand.d x18, x17, (x10)
li x15, 1 # SDModel boundary_value: integer boundary operand
andi x18, x15, -1556
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f15, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmax.d f14, f14, f17
csrrs x14, fflags, x0
li x2, 2415919043
c.ldsp x15, 16(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f15, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919065
amomin.w x15, x14, (x12)
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 1(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x17, x16, x17
fle.d x20, f14, f15
csrrs x13, fflags, x0
li x11, 2415919070
lbu x18, 4(x11)
subw x20, x16, x17
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f15, 6(x9)
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.subw x15, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f20, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x20, x15
fsgnjn.s f16, f18, f19
csrrs x15, fflags, x0
sext.b x18, x16
remu x17, x14, x20
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 0(x9)
li x9, 2415919062
amominu.w.rl x13, x15, (x9)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x14, x19
li x10, 2415919055
flw f18, 5(x10)
csrrs x18, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
srai x14, x14, 11
c.nop
li x14, 1 # SDModel boundary_value: integer boundary operand
slti x16, x14, -1927
li x9, 2415919038
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x16, x18, (x9)
min x14, x20, x14
c.add x16, x18
li x13, 0 # SDModel boundary_value: integer boundary operand
addi x17, x13, 878
li x14, 1 # SDModel boundary_value: integer boundary operand
bexti x15, x14, 39
clz x17, x13
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x16, x19, x17
c.li x18, 16
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x15, x16
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x19, 8(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f13, f14, f13, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
andi x14, x20, 1389
fnmsub.d f14, f16, f14, f20, rmm
csrrs x13, fflags, x0
and x15, x17, x20
li x15, 0 # SDModel boundary_value: integer boundary operand
sext.h x18, x15
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x15, x20, 1969
c.addw x15, x15
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x17, x16
li x8, 2415919045
amoand.d.rl x20, x20, (x8)
mulw x20, x13, x13
addw x20, x15, x20
srliw x16, x19, 15
c.addw x15, x15
srai x19, x17, 2
or x14, x18, x17
fcvt.s.wu f17, x16, rmm
csrrs x17, fflags, x0
fltq.d x18, f17, f14
csrrs x19, fflags, x0
fadd.d f15, f18, f17, rne
csrrs x15, fflags, x0
li x11, 2415919051
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x19, x16, (x11)
fle.s x13, f19, f16
csrrs x15, fflags, x0
bset x14, x16, x16
li x9, 2415919045
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x20, x13, (x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f20, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x10)
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 9(x12)
csrrs x14, fflags, x0
fsgnjn.s f15, f16, f16
csrrs x17, fflags, x0
fcvt.d.wu f20, x13
csrrs x15, fflags, x0
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x18, 13(x8)
ctzw x16, x13
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x14, x19
c.ebreak
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x17, dyn
csrrs x20, fflags, x0
fltq.s x14, f15, f20
csrrs x17, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x14, x14
fcvt.s.w f13, x16, dyn
csrrs x13, fflags, x0
li x8, 2415919053
lhu x17, 0(x8)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x17, x15, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x14, x18, (x9)
fle.d x18, f17, f19
csrrs x14, fflags, x0
divuw x16, x15, x18
sh2add.uw x18, x17, x15
slliw x20, x17, 0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f20, f13, f15, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.d f18, f15, f20
csrrs x16, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
srlw x20, x17, x17
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x16, x14, x18
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x14, x17, (x11)
c.li x13, 14
li x9, 2415919072
amoswap.w.rl x14, x16, (x9)
fle.s x18, f14, f14
csrrs x19, fflags, x0
fmsub.s f18, f19, f18, f18, dyn
csrrs x20, fflags, x0
fle.d x16, f13, f13
csrrs x13, fflags, x0
c.lui x19, 0x12
li x8, 2415919069
flw f16, 2(x8)
csrrs x19, fflags, x0
c.mv x20, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f14, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
froundnx.d f16, f18, dyn
csrrs x13, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x20, rdn
csrrs x19, fflags, x0
c.li x17, 24
li x15, 1 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
cpop x18, x19
li x11, 2415919056
amominu.w.aqrl x20, x19, (x11)
fcvt.w.s x15, f17, dyn
csrrs x14, fflags, x0
fmaxm.s f13, f19, f16
csrrs x19, fflags, x0
fence.i
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x18, x15, (x8)
feq.d x18, f14, f14
csrrs x14, fflags, x0
fence.i
fmsub.d f14, f15, f19, f13, rup
csrrs x15, fflags, x0
bset x16, x15, x16
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x17, rdn
csrrs x15, fflags, x0
fli.s f20, 0x1.0p-16
csrrs x18, fflags, x0
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f15, 4(x12)
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sra x14, x18, x20
minu x20, x13, x14
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 0(sp)
fmv.d.x f17, x17
csrrs x14, fflags, x0
fmax.d f19, f20, f13
csrrs x19, fflags, x0
bset x20, x13, x17
slti x17, x13, -1590
fcvt.d.w f20, x19
csrrs x14, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
ctzw x15, x14
fmsub.d f19, f13, f17, f17, rdn
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f14, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
feq.d x16, f14, f18
csrrs x15, fflags, x0
fence iow, iorw
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f20, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fdiv.d f16, f14, f13, dyn
csrrs x20, fflags, x0
addi x17, x15, -1390
sh1add x16, x14, x17
li x9, 2415919034
c.lw x13, 0(x9)
addi x14, x19, 561
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x17, x13, x15
li x16, 19
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x17, fflags, x16
fmadd.s f18, f18, f14, f13, rne
csrrs x17, fflags, x0
fsub.s f13, f19, f19, rmm
csrrs x20, fflags, x0
remuw x17, x19, x20
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x12, 2415919066
li x13, -1 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x13, x19, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f20, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.nop
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x19, 16(sp)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x17
csrrs x18, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
sra x20, x19, x15
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 0(sp)
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f18, f16, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.subw x14, x14
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x19, x15
mulw x13, x20, x17
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x17, x16, x14
subw x16, x20, x13
fleq.d x18, f18, f15
csrrs x14, fflags, x0
fence.i
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f13, 7(x11)
csrrs x20, fflags, x0
srl x20, x19, x19
c.lui x14, 0xfffe0
fence iw, or
fcvt.wu.s x18, f20, dyn
csrrs x16, fflags, x0
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x14, 9(x10)
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 12(x11)
li x9, 2415919065
c.lw x15, 4(x9)
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x18, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
rem x14, x20, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f13, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x15, x13, 40
srliw x14, x15, 23
fle.d x18, f14, f16
csrrs x14, fflags, x0
fadd.d f18, f13, f13, dyn
csrrs x13, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f15, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
xor x17, x14, x17
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x15, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f19, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 0(x9)
fmv.x.w x13, f19
csrrs x20, fflags, x0
c.addi16sp sp, 16
fence.i
fmv.x.d x16, f15
csrrs x13, fflags, x0
fsgnjn.s f13, f13, f18
csrrs x19, fflags, x0
li x12, 2415919034
fld f14, 9(x12)
csrrs x18, fflags, x0
c.addi16sp sp, 16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f15, f18, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x14, x18
fnmadd.s f18, f15, f15, f18, dyn
csrrs x18, fflags, x0
bext x17, x16, x19
li x13, 0 # SDModel boundary_value: integer boundary operand
slti x18, x13, 1512
fcvt.wu.d x18, f20, rup
csrrs x15, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 16(sp)
li x12, 2415919058
fsd f15, 3(x12)
csrrs x15, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x19, x20, 44
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.rl x17, x18, (x8)
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 7(x12)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x14, x20
fmul.s f13, f13, f20, rmm
csrrs x17, fflags, x0
li x10, 2415919035
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x18, x16, (x10)
fmadd.d f13, f17, f18, f17, dyn
csrrs x13, fflags, x0
fcvt.wu.s x17, f16, dyn
csrrs x19, fflags, x0
mulw x13, x16, x15
fli.d f19, 4.0
csrrs x13, fflags, x0
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 5(x11)
fmin.d f18, f15, f16
csrrs x13, fflags, x0
fcvtmod.w.d x19, f18, rtz
csrrs x14, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x15, x17, (x9)
fltq.s x17, f14, f19
csrrs x17, fflags, x0
li x11, 2415919063
amoor.d.aqrl x14, x15, (x11)
fence iorw, iw
li x11, 2415919059
amoor.w.rl x13, x13, (x11)
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x15, x18
fcvtmod.w.d x13, f16, rtz
csrrs x13, fflags, x0
fsgnj.s f19, f14, f17
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x17, x15, x16
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
xori x17, x13, 976
fmaxm.d f18, f20, f14
csrrs x14, fflags, x0
srlw x15, x17, x13
li x11, 2415919072
fld f17, 1(x11)
csrrs x19, fflags, x0
fcvt.w.s x17, f13, dyn
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f16, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x14, x14
li x17, -1 # SDModel boundary_value: integer boundary operand
sh1add x18, x17, x14
csrrsi x20, fcsr, 4
fence.i
li x11, 2415919064
amomaxu.w.aqrl x16, x17, (x11)
li x11, 2415919042
amoor.d.aq x14, x17, (x11)
li x17, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x17, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f20, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x13, x20, (x8)
mulhsu x17, x18, x17
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x16, 11
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f19, f18, f13, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
xori x18, x19, -304
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 0(x10)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x19, x19, x17
fmv.x.w x20, f16
csrrs x16, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x13, x20, x16
li x11, 2415919043
ld x16, 14(x11)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x15, rup
csrrs x14, fflags, x0
li x8, 2415919069
ld x17, 6(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f15, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f13, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmin.s f15, f15, f15
csrrs x20, fflags, x0
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x13, 6(x12)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x16, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f15, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f20, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
remuw x20, x19, x17
ctz x19, x13
fleq.s x15, f19, f13
csrrs x13, fflags, x0
subw x16, x15, x18
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x17
csrrs x19, fflags, x0
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 1(x11)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d x19, x13, (x12)
xori x17, x17, -498
fsub.s f19, f20, f14, rdn
csrrs x17, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x16, x13, (x8)
li x18, -1 # SDModel boundary_value: integer boundary operand
binv x17, x18, x19
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.aq x15, x13, (x8)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x13
csrrs x14, fflags, x0
fence.i
li x10, 2415919065
lhu x19, 0(x10)
and x13, x16, x17
li x19, 0 # SDModel boundary_value: integer boundary operand
sub x18, x19, x15
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
ori x16, x13, 330
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f13, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x13, x19
fcvt.wu.s x16, f18, dyn
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x13, x14
li x8, 2415919037
amomaxu.d.aqrl x14, x15, (x8)
fle.d x20, f19, f19
csrrs x17, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x13
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f20, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f19, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.tso
remu x20, x14, x20
li x16, -1 # SDModel boundary_value: integer boundary operand
sh3add x18, x16, x20
c.ebreak
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x15, x14, (x12)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x20, x16
froundnx.d f16, f15, rmm
csrrs x15, fflags, x0
li x12, 2415919037
flw f13, 0(x12)
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 4(x11)
sh3add x18, x20, x15
li x11, 2415919049
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x14, x16, (x11)
subw x15, x15, x16
sraiw x13, x17, 22
ctzw x17, x19
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x14, x14, (x11)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x16, x17, x18
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
addiw x19, x18, -978
sh2add x15, x18, x14
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x15
csrrs x17, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x13, x13
li x9, 2415919036
lhu x18, 1(x9)
fminm.d f15, f19, f19
csrrs x13, fflags, x0
fmax.s f13, f17, f14
csrrs x18, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f18, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
ctz x13, x14
bclri x13, x16, 41
c.addw x15, x13
and x15, x20, x19
froundnx.s f20, f20, dyn
csrrs x15, fflags, x0
cpop x19, x13
c.nop
fmv.w.x f20, x20
csrrs x20, fflags, x0
maxu x13, x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f15, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x14, x18
sraiw x14, x13, 3
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x13, dyn
csrrs x16, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x12)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x20, x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f13, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
max x19, x19, x20
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x15, 22
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x18, x17, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f16, f20, f19, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fleq.d x20, f17, f18
csrrs x18, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x14, x18, (x9)
xori x18, x20, -88
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
sh2add.uw x20, x17, x13
feq.s x18, f17, f13
csrrs x19, fflags, x0
fround.s f19, f18, rdn
csrrs x20, fflags, x0
fcvt.lu.d x18, f19, rmm
csrrs x16, fflags, x0
sext.b x18, x13
li x18, 6571987297010127704
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x15, dpc, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f16, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 16(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f20, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
lui x16, 352256
li x13, 1 # SDModel boundary_value: integer boundary operand
or x14, x13, x17
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
and x18, x19, x18
fsgnjn.d f13, f13, f20
csrrs x14, fflags, x0
li x8, 2415919035
amomaxu.w.aqrl x16, x13, (x8)
li x9, 2415919035
c.sd x14, 8(x9)
or x16, x17, x13
fsqrt.d f17, f16, rmm
csrrs x17, fflags, x0
li x9, 2415919036
c.sw x13, 16(x9)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x13, x15
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 14(x10)
fmsub.d f15, f13, f13, f18, rmm
csrrs x18, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d x13, x20, (x10)
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x17, 7(x10)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x16, x16, x13
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
max x17, x13, x16
li x9, 2415919067
amoadd.d.rl x15, x17, (x9)
li x16, 0 # SDModel boundary_value: integer boundary operand
bset x13, x16, x18
li x9, 2415919061
fsw f13, 7(x9)
csrrs x18, fflags, x0
sltu x15, x13, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f20, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srai x14, 15
fleq.s x13, f18, f13
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f17, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x20, x13, x20
fcvt.s.lu f18, x17, rmm
csrrs x16, fflags, x0
li x12, 2415919036
amoadd.w.aq x17, x20, (x12)
fnmadd.s f15, f18, f15, f19, dyn
csrrs x15, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x15, 46
mulhsu x18, x18, x13
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x19, x15, (x9)
sll x17, x17, x13
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x17, x20
clzw x17, x20
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x16, x14
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x14, -23
fltq.d x14, f16, f14
csrrs x13, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x14, x20, x19
fdiv.d f16, f16, f19, rne
csrrs x15, fflags, x0
bexti x19, x13, 18
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x13, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x12, 2415919053
lb x13, 12(x12)
fmaxm.d f20, f19, f14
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