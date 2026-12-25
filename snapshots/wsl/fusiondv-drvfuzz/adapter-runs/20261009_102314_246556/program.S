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
li x13, 0x60028a27de845870
li x14, 0xc745189e7effa62
li x15, 0xa13a0cfc8964a52e
li x16, 0xb2f945f0f6d0c638
li x17, 0xd5faa9664d0779a2
li x18, 0x5a92db7ee3a8e4ad
li x19, 0xc79432c76a0d0157
li x20, 0x5735ef3ac7675217
li x8, 0x1731179d19317a5e
fmv.d.x f13, x8
li x8, 0x6f8e52d2cc5bea6c
fmv.d.x f14, x8
li x8, 0x7ca7f6135a70c3fa
fmv.d.x f15, x8
li x8, 0xbc8d90b3407065f8
fmv.d.x f16, x8
li x8, 0x4a2684b95bf6a266
fmv.d.x f17, x8
li x8, 0xf09305ec53f0c169
fmv.d.x f18, x8
li x8, 0xdfaee60802808c00
fmv.d.x f19, x8
li x8, 0xb60bae037ce31090
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x9e5636249e013e29
sd x10, 0(x9)
li x10, 0x70e63e991d621aa3
sd x10, 8(x9)
li x10, 0x6753060f610ae6db
sd x10, 16(x9)
li x10, 0xf2a90a38d42285d6
sd x10, 24(x9)
li x10, 0x6752e505d20b48eb
sd x10, 32(x9)
li x10, 0xb88d12778756c2a9
sd x10, 40(x9)
li x10, 0xb86a5b2f946752fd
sd x10, 48(x9)
li x10, 0x61db4030e790589
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x19, x13, (x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f19, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x14, 51
addi x16, x18, 1322
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f15, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
cpopw x14, x14
c.nop
li x12, 2415919043
c.ld x13, 8(x12)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x16, x13, (x11)
li x15, 0 # SDModel boundary_value: integer boundary operand
or x13, x15, x20
slliw x16, x13, 13
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d x17, x20, (x8)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slli x20, x18, 61
lui x13, 671744
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x18, x17, x15
mul x17, x18, x18
mulh x14, x17, x14
max x18, x20, x18
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x13, x19, 419
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x19, x19, 31
srlw x19, x14, x13
c.addw x13, x15
li x12, 2415919046
lh x13, 12(x12)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f19, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x13, x19
li x20, 1 # SDModel boundary_value: integer boundary operand
srl x13, x20, x17
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x17, 2(x9)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x13, 62
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f17, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919068
fsw f17, 1(x12)
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f13, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmadd.s f18, f18, f18, f15, rmm
csrrs x16, fflags, x0
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x13, x19
srliw x14, x16, 11
addw x17, x17, x17
c.addi x13, 28
fle.d x14, f15, f18
csrrs x16, fflags, x0
addi x14, x19, 1679
fnmsub.s f16, f16, f20, f14, dyn
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x17, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f16, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.s x14, f19, f16
csrrs x20, fflags, x0
addi x16, x16, -738
fmadd.d f16, f19, f17, f18, dyn
csrrs x18, fflags, x0
fence.i
fnmsub.d f13, f14, f14, f16, rmm
csrrs x17, fflags, x0
fmax.d f14, f17, f20
csrrs x16, fflags, x0
li x11, 2415919062
sh x17, 0(x11)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x18, x17, (x8)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f13, f20, f14, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnjx.s f16, f19, f18
csrrs x13, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x14, x16, x20
fmv.x.w x19, f17
csrrs x13, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
sraw x19, x20, x19
c.addi x13, -19
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x17, x13
li x8, 2415919051
lw x19, 16(x8)
sll x20, x16, x14
slli.uw x15, x14, 33
addiw x14, x15, -412
slli.uw x15, x16, 19
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x14, 5(x10)
fcvt.l.s x14, f14, rtz
csrrs x15, fflags, x0
fltq.d x16, f15, f15
csrrs x15, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x16, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f15, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x18, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f17, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x16, x20
remu x13, x20, x15
fmin.s f15, f15, f16
csrrs x14, fflags, x0
fcvt.l.s x16, f20, dyn
csrrs x13, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 12(sp)
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x18, rmm
csrrs x19, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
bclri x18, x20, 19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.srai x13, 5
li x15, 0 # SDModel boundary_value: integer boundary operand
xor x18, x15, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f17, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmv.w.x f14, x14
csrrs x14, fflags, x0
froundnx.s f17, f18, rdn
csrrs x18, fflags, x0
sh3add.uw x19, x16, x14
fli.s f14, 1.75
csrrs x20, fflags, x0
li x12, 2415919048
amomaxu.d x13, x14, (x12)
fmaxm.s f20, f14, f16
csrrs x18, fflags, x0
mulhu x20, x20, x20
fdiv.d f14, f14, f15, rne
csrrs x17, fflags, x0
li x10, 2415919072
lw x20, 15(x10)
li x2, 2415919067
c.swsp x20, 12(sp)
csrrsi x16, fcsr, 22
fence.i
fcvt.w.s x16, f15, dyn
csrrs x17, fflags, x0
li x9, 2415919033
lbu x16, 12(x9)
ori x15, x20, -1564
bclr x18, x14, x16
slt x20, x16, x19
li x9, 2415919058
amoor.w.rl x16, x18, (x9)
slli.uw x15, x13, 11
li x10, 2415919069
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x14, x14, (x10)
srli x20, x19, 29
c.ebreak
fround.d f13, f16, dyn
csrrs x13, fflags, x0
fminm.s f20, f20, f15
csrrs x17, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x16, x20
c.sub x14, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x14
csrrs x13, fflags, x0
c.add x14, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f13, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
divuw x14, x18, x19
li x13, -1 # SDModel boundary_value: integer boundary operand
bclr x13, x13, x13
divu x17, x13, x15
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x17, 1(x11)
li x15, -1 # SDModel boundary_value: integer boundary operand
sltiu x14, x15, -1524
li x12, 2415919045
amoxor.w.aq x14, x18, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f20, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
srl x19, x20, x14
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 10(x12)
csrrs x15, fflags, x0
fcvt.d.l f20, x16, rup
csrrs x16, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 0(x10)
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x13, dyn
csrrs x20, fflags, x0
c.addiw x16, -22
slt x16, x19, x14
fcvt.d.w f15, x15
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
remuw x20, x18, x15
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 13(x8)
froundnx.s f19, f18, rdn
csrrs x14, fflags, x0
bset x13, x14, x19
fsgnjx.d f17, f15, f13
csrrs x15, fflags, x0
li x11, 2415919051
amomin.d.aq x14, x19, (x11)
sltiu x15, x16, 996
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x18, x16, 31
li x10, 2415919033
sd x16, 3(x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f13, f17, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
bext x13, x17, x19
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 12(x9)
fleq.s x18, f20, f14
csrrs x20, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x17, x17
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x16, 4(x8)
c.andi x13, -4
li x14, 0 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x11, 2415919062
lbu x18, 8(x11)
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 9(x8)
li x16, 1 # SDModel boundary_value: integer boundary operand
sra x18, x16, x19
c.li x17, -11
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f15, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x15, x17, (x8)
sh1add.uw x18, x16, x13
li x18, 0 # SDModel boundary_value: integer boundary operand
sll x17, x18, x15
fence.i
fnmsub.s f17, f19, f16, f15, dyn
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f14, f17, f19, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
sh3add.uw x17, x16, x18
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x14, x14, 45
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x17, x15, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f20, f15, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
remu x13, x20, x14
fltq.s x17, f16, f15
csrrs x19, fflags, x0
bseti x16, x17, 61
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2993498281 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1153271984 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f15, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmsub.d f13, f13, f15, f14, dyn
csrrs x20, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x18, rne
csrrs x15, fflags, x0
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 6(x10)
csrrs x18, fflags, x0
add.uw x17, x13, x20
sltu x15, x20, x16
fence.i
or x18, x14, x16
clzw x18, x17
li x2, 2415919053
c.ldsp x13, 0(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f20, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
slt x18, x18, x14
fmin.d f15, f13, f18
csrrs x18, fflags, x0
fround.s f15, f13, rmm
csrrs x13, fflags, x0
fleq.d x17, f15, f16
csrrs x18, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x19, x16, (x9)
lui x16, 462848
fleq.s x15, f18, f20
csrrs x14, fflags, x0
divu x20, x19, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x16, x18, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 6314360716780569192 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 8952431985227290775 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f20, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x17, x15, x14
li x8, 2415919066
fld f13, 1(x8)
csrrs x16, fflags, x0
mulw x19, x18, x14
li x15, -1 # SDModel boundary_value: integer boundary operand
c.add x13, x15
ctz x15, x16
li x9, 2415919065
amominu.d x15, x14, (x9)
c.addiw x16, 16
li x17, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x17
csrrs x17, fflags, x0
li x8, 2415919040
fld f16, 7(x8)
csrrs x18, fflags, x0
mul x17, x15, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f16, f13, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x15, x17, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f13, f15, f17, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919043
amoswap.w.rl x20, x18, (x9)
remu x20, x16, x19
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x18
csrrs x18, fflags, x0
li x9, 2415919053
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x15, x20, (x9)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x13, x15
fsgnj.d f19, f18, f16
csrrs x18, fflags, x0
slt x20, x16, x20
csrrci x18, dcsr, 12
froundnx.s f18, f13, rmm
csrrs x16, fflags, x0
c.li x15, -14
fadd.d f20, f14, f13, rmm
csrrs x17, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x18, x17, (x12)
li x18, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x18
csrrs x20, fflags, x0
li x10, 2415919068
c.lw x14, 0(x10)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
min x13, x14, x20
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x15, x18, 25
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
sh1add x13, x18, x16
li x12, 2415919053
c.lw x13, 8(x12)
li x19, 1 # SDModel boundary_value: integer boundary operand
max x19, x19, x19
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
xori x13, x14, 737
subw x13, x15, x19
fli.d f15, 0x1.0p-3
csrrs x13, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 0(sp)
sllw x16, x13, x14
sh1add x19, x19, x16
fli.d f18, 0.875
csrrs x18, fflags, x0
add x15, x14, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f15, f20, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
slli x17, x18, 47
fadd.s f15, f18, f19, rmm
csrrs x16, fflags, x0
max x13, x13, x19
bext x16, x17, x13
c.addw x13, x14
fcvt.s.w f19, x19, rmm
csrrs x16, fflags, x0
fmsub.d f15, f20, f16, f19, rmm
csrrs x19, fflags, x0
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x9, 2415919046
sb x20, 2(x9)
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x16, 2(x10)
ctzw x19, x13
li x9, 2415919053
amomax.w.aqrl x20, x14, (x9)
li x10, 2415919043
fsw f14, 15(x10)
csrrs x16, fflags, x0
li x8, 2415919038
lhu x17, 1(x8)
fle.s x16, f13, f13
csrrs x14, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x16, -6
add x16, x16, x14
srl x14, x14, x13
c.subw x15, x15
fsgnjx.s f17, f13, f13
csrrs x17, fflags, x0
divu x19, x15, x13
addi x13, x17, -1604
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x14, x14, x16
li x9, 2415919051
fld f18, 11(x9)
csrrs x14, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 8(x12)
li x20, -1 # SDModel boundary_value: integer boundary operand
cpop x13, x20
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 8(x10)
fence.i
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 6(x8)
li x17, -1 # SDModel boundary_value: integer boundary operand
zext.h x18, x17
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x19, x18, (x8)
fdiv.s f19, f15, f16, rtz
csrrs x18, fflags, x0
fence.tso
li x12, 2415919041
ld x20, 8(x12)
li x9, 2415919060
li x19, 1 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x19, x18, (x9)
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x14, 7(x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f18, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x13, x20, (x11)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x20, x19, (x8)
li x8, 2415919071
li x14, 0 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x14, x13, (x8)
fcvt.lu.d x19, f19, rtz
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
lui x14, 483328
li x17, 1 # SDModel boundary_value: integer boundary operand
c.mv x13, x17
clzw x20, x20
cpop x15, x20
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 16(x9)
li x13, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x13
csrrs x18, fflags, x0
fdiv.s f19, f13, f17, rup
csrrs x17, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
slli x16, x18, 38
li x12, 2415919044
amoor.d.aqrl x14, x17, (x12)
fcvt.d.wu f13, x20
csrrs x19, fflags, x0
fence.i
li x17, 1 # SDModel boundary_value: integer boundary operand
add x16, x17, x18
sltiu x19, x13, 433
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f18, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.tso
fcvt.w.d x14, f19, rmm
csrrs x18, fflags, x0
srli x19, x18, 50
li x8, 2415919037
lh x16, 2(x8)
fence.i
fadd.s f18, f17, f20, rne
csrrs x14, fflags, x0
fence.i
li x12, 2415919044
lbu x15, 14(x12)
fcvt.s.l f19, x17, rne
csrrs x19, fflags, x0
fmadd.s f19, f14, f16, f17, rdn
csrrs x16, fflags, x0
ctz x18, x13
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x20, x13
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x15, x15
fnmsub.s f16, f14, f14, f19, rmm
csrrs x13, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x18, x13, x18
fle.d x19, f19, f16
csrrs x17, fflags, x0
fli.s f19, 0.3125
csrrs x18, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 8(sp)
fltq.s x16, f19, f15
csrrs x14, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x13, x19, x13
lui x18, 397312
c.slli x20, 8
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 3511084349240111152 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f20, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x19, dyn
csrrs x17, fflags, x0
sh2add x14, x13, x17
rem x15, x14, x20
fcvt.lu.s x17, f13, dyn
csrrs x14, fflags, x0
min x14, x18, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f18, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -1707254229750112970
csrrw x18, mtval2, x15
max x14, x20, x15
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
c.subw x13, x15
cpop x17, x17
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x19, -9
fnmadd.d f20, f15, f20, f18, rdn
csrrs x17, fflags, x0
remw x13, x17, x20
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x16, rdn
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f16, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 12(x9)
fdiv.d f13, f14, f18, rdn
csrrs x18, fflags, x0
fltq.d x16, f13, f19
csrrs x20, fflags, x0
fmsub.d f19, f13, f19, f14, dyn
csrrs x16, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
c.addiw x17, 21
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 7(x8)
slliw x14, x20, 11
li x8, 2415919057
amoxor.d.rl x19, x13, (x8)
c.xor x14, x15
fle.s x15, f14, f17
csrrs x19, fflags, x0
fsgnj.d f13, f14, f17
csrrs x15, fflags, x0
fcvtmod.w.d x18, f18, rtz
csrrs x16, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
srl x18, x17, x18
fcvt.s.w f15, x15, rup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.add x15, x15
cpopw x18, x18
li x17, 1 # SDModel boundary_value: integer boundary operand
bclri x17, x17, 57
c.andi x13, -15
c.addi x17, -8
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrsi x13, dscratch1, 25
li x12, 2415919050
c.lw x15, 4(x12)
addw x19, x19, x18
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x17, x15, x13
fli.d f18, inf
csrrs x16, fflags, x0
lui x20, 430080
c.or x15, x14
fltq.d x17, f14, f19
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
clzw x18, x17
fmadd.s f15, f15, f20, f13, rup
csrrs x13, fflags, x0
fle.s x18, f14, f14
csrrs x20, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x18, x15, x13
fsgnjx.d f19, f18, f18
csrrs x19, fflags, x0
flt.s x16, f13, f13
csrrs x13, fflags, x0
fcvt.lu.s x17, f16, rne
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x13
csrrs x15, fflags, x0
fminm.d f20, f20, f18
csrrs x19, fflags, x0
fcvt.w.d x19, f13, dyn
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x15
csrrs x19, fflags, x0
fnmsub.d f15, f19, f18, f13, rup
csrrs x17, fflags, x0
fence.i
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x20, rtz
csrrs x20, fflags, x0
clz x19, x18
c.lui x16, 0x7
bext x19, x17, x15
c.li x15, -26
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f17, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
subw x20, x19, x13
slti x20, x13, -38
fmv.d.x f14, x13
csrrs x19, fflags, x0
li x16, 103
csrrc x20, fcsr, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f16, f20, f18, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fsub.d f14, f14, f16, rtz
csrrs x20, fflags, x0
li x11, 2415919061
lw x14, 1(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f19, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.s f18, f13, f16
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x14, -18
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srli x14, 3
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x16, x16
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x13, x14
fminm.s f16, f19, f19
csrrs x20, fflags, x0
froundnx.d f13, f20, dyn
csrrs x15, fflags, x0
li x8, 2415919071
amomax.w.aq x20, x13, (x8)
li x11, 2415919042
amominu.w x19, x15, (x11)
li x19, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x19, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1090077422 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1437033525 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f18, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
feq.d x18, f14, f13
csrrs x19, fflags, x0
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f19, 8(x12)
csrrs x20, fflags, x0
sh3add.uw x16, x15, x18
li x12, 2415919063
li x17, 1 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x17, x15, (x12)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x15, x16, 13
fcvt.d.l f19, x13, rup
csrrs x16, fflags, x0
fle.d x13, f15, f14
csrrs x20, fflags, x0
c.or x14, x14
li x11, 2415919032
li x19, 1 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x19, x18, (x11)
fdiv.s f16, f16, f18, rdn
csrrs x15, fflags, x0
li x2, 2415919055
c.sdsp x16, 8(sp)
li x16, -1 # SDModel boundary_value: integer boundary operand
zext.h x20, x16
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x16, x19, (x9)
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 15(x8)
c.addi16sp sp, 16
fminm.s f19, f19, f20
csrrs x20, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x19, x19
bclr x15, x17, x19
fcvt.s.d f17, f18, rmm
csrrs x19, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x18, x20, (x9)
li x12, 2415919057
lw x20, 13(x12)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x15, x14, (x12)
sh2add.uw x20, x20, x19
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x20, 3(x11)
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 2(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f17, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x14, 5(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
srliw x19, x20, 7
li x15, 0 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
fence.i
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 0(x12)
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x15, 4(sp)
fnmadd.s f16, f20, f20, f15, rtz
csrrs x19, fflags, x0
li x9, 2415919046
lhu x14, 4(x9)
fmin.s f16, f17, f17
csrrs x13, fflags, x0
c.mv x13, x17
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srai x14, 21
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x17, x16
li x14, 0 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
fmv.x.w x18, f16
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmax.d f14, f16, f18
csrrs x19, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 16(sp)
bext x19, x17, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f18, f15, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
and x20, x18, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
binv x19, x16, x19
fmsub.s f16, f15, f15, f13, dyn
csrrs x17, fflags, x0
csrrci x13, time, 20
fcvt.w.s x15, f15, rmm
csrrs x18, fflags, x0
li x11, 2415919068
lw x19, 4(x11)
li x12, 2415919052
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x14, x14, (x12)
fminm.d f16, f14, f13
csrrs x14, fflags, x0
rem x14, x18, x13
fmadd.d f19, f15, f20, f20, dyn
csrrs x19, fflags, x0
fmaxm.s f20, f14, f20
csrrs x20, fflags, x0
fltq.s x19, f19, f13
csrrs x14, fflags, x0
sraw x14, x19, x17
c.mv x17, x20
sext.h x17, x15
li x12, 2415919068
sh x20, 13(x12)
li x20, -1 # SDModel boundary_value: integer boundary operand
addi x13, x20, 793
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.ebreak
fence iorw, w
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 4(x9)
bclr x20, x13, x14
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slti x16, x14, 1471
fmsub.d f16, f16, f16, f15, rup
csrrs x16, fflags, x0
li x8, 2415919055
amoswap.d x14, x19, (x8)
srliw x13, x16, 27
fmaxm.d f17, f15, f19
csrrs x19, fflags, x0
fcvt.wu.d x13, f19, dyn
csrrs x19, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x20, x17, x15
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x14, x20, (x8)
srli x19, x14, 6
li x8, 2415919049
amomin.d x19, x15, (x8)
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f18, 10(x9)
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f14, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fli.s f16, 256.0
csrrs x15, fflags, x0
li x9, 2415919039
amoswap.w.rl x13, x14, (x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f18, f17, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
max x20, x14, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919040
sd x19, 15(x10)
srai x13, x16, 44
li x11, 2415919068
amoor.w.aqrl x15, x17, (x11)
sraiw x16, x19, 14
fence.i
fltq.s x18, f17, f14
csrrs x18, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x19, x18, -205
bexti x13, x13, 63
fcvt.d.l f13, x15, rne
csrrs x20, fflags, x0
fltq.s x20, f19, f17
csrrs x17, fflags, x0
minu x13, x14, x13
fcvt.d.w f20, x16
csrrs x13, fflags, x0
ctz x17, x14
sraw x13, x20, x14
fmv.d.x f17, x20
csrrs x19, fflags, x0
min x20, x16, x20
xori x14, x18, -681
fdiv.s f18, f18, f20, rtz
csrrs x16, fflags, x0
xor x14, x18, x20
bseti x15, x17, 33
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f16, f17, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -1980261862305063051 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -5413216479371374254 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f18, f14, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.d.w f13, x16
csrrs x18, fflags, x0
c.ebreak
fmul.s f18, f15, f15, rtz
csrrs x20, fflags, x0
fcvt.d.l f15, x17, rtz
csrrs x17, fflags, x0
li x13, -4092456855406341453
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x19, dscratch1, x13
fmadd.s f18, f16, f15, f14, rmm
csrrs x19, fflags, x0
addi x20, x18, 1888
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x20, x20, 7
li x14, 1 # SDModel boundary_value: integer boundary operand
srliw x18, x14, 5
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 12(sp)
li x17, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x17
csrrs x16, fflags, x0
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 1(x12)
csrrs x19, fflags, x0
fcvt.wu.d x20, f14, rne
csrrs x14, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x14
csrrs x13, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w x19, x15, (x9)
c.sub x14, x13
fence.i
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.rl x18, x15, (x12)
li x9, 2415919034
amomin.d.aq x14, x15, (x9)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x17, x19, 1
cpopw x13, x15
bext x18, x16, x17
fmax.s f19, f16, f15
csrrs x16, fflags, x0
bclr x16, x15, x13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x15, x15, x17
fli.d f20, 0x1.0p-8
csrrs x19, fflags, x0
li x12, 2415919055
amomax.d.aqrl x17, x15, (x12)
li x16, -1 # SDModel boundary_value: integer boundary operand
mulhu x13, x16, x17
fence ow, o
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f17, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x20, 8(sp)
fcvt.lu.s x16, f19, rtz
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f13, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x8)
fence.i
fmv.x.w x13, f16
csrrs x13, fflags, x0
fli.d f15, 8.0
csrrs x15, fflags, x0
srli x19, x17, 56
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x20, x20
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 1(x8)
csrrs x16, fflags, x0
fleq.s x18, f17, f14
csrrs x19, fflags, x0
divuw x17, x14, x20
max x14, x19, x18
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
binv x17, x20, x15
fnmadd.d f13, f15, f17, f17, rtz
csrrs x17, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 8(x8)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x14, x15, x14
li x8, 2415919033
fld f13, 15(x8)
csrrs x15, fflags, x0
mul x13, x19, x16
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fcvt.d.l f19, x17, dyn
csrrs x15, fflags, x0
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x19, x16
fltq.d x17, f13, f15
csrrs x17, fflags, x0
fnmadd.d f16, f13, f14, f16, rtz
csrrs x18, fflags, x0
li x8, 2415919045
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x15, x16, (x8)
li x11, 2415919037
li x14, 1 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x14, x15, (x11)
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sub x18, x13, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x14, 20
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x20, x19, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f19, f20, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
sh3add.uw x16, x19, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f14, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x18, x17, (x10)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x14, 18
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f13, f18, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x13, x17, -871
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x14, x14, x18
sh3add.uw x18, x19, x18
c.slli x17, 23
fltq.s x20, f15, f20
csrrs x15, fflags, x0
fleq.s x17, f15, f20
csrrs x17, fflags, x0
remuw x16, x13, x15
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x19, 7(x12)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x13, x13
min x18, x15, x19
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x16, 59
fnmsub.d f18, f16, f13, f14, rtz
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fcvt.s.lu f13, x17, rup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f13, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x16, 24
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
sh1add x20, x16, x16
remuw x20, x20, x19
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x16, x17
andi x18, x15, 1281
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 16(x9)
li x10, 2415919055
li x16, -1 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x16, x20, (x10)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x18
csrrs x16, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x14, x14, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
bexti x16, x16, 9
li x10, 2415919059
fsd f16, 4(x10)
csrrs x14, fflags, x0
li x11, 2415919064
lbu x16, 0(x11)
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x15, 8(x11)
fence.i
fmaxm.s f17, f20, f13
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919071
fsw f16, 6(x10)
csrrs x17, fflags, x0
csrrci x16, mtval2, 0
li x16, 1 # SDModel boundary_value: integer boundary operand
maxu x20, x16, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f13, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f17, f20, f16, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x14, x18, x17
add.uw x17, x16, x13
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x15, x18
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x19, x16, x18
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f16, f15, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
xori x20, x18, -973
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x16, x15, (x9)
li x9, 2415919069
amoand.w.rl x15, x14, (x9)
li x8, 2415919072
amoswap.w.aq x13, x13, (x8)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x18, x17, (x9)
remw x20, x13, x20
sh1add.uw x15, x17, x16
li x8, 2415919052
lb x18, 4(x8)
bclri x16, x18, 28
fcvtmod.w.d x18, f16, rtz
csrrs x17, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
bclr x14, x15, x15
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclri x15, x15, 47
fcvt.lu.s x18, f14, dyn
csrrs x16, fflags, x0
feq.s x15, f19, f13
csrrs x15, fflags, x0
fcvt.w.d x17, f17, rup
csrrs x19, fflags, x0
maxu x13, x19, x14
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x20, x13, -1730
li x10, 2415919056
li x14, 0 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x14, x20, (x10)
li x10, 2415919054
amomin.d.aqrl x17, x13, (x10)
fsgnjn.s f15, f19, f16
csrrs x13, fflags, x0
li x11, 2415919042
amomax.w.rl x18, x13, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 0(sp)
fcvt.s.lu f19, x19, dyn
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f13, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sltiu x18, x19, -122
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f19, 1(x12)
csrrs x16, fflags, x0
fence.i
orc.b x15, x13
fence.i
li x9, 2415919040
amominu.w.aqrl x17, x17, (x9)
fmaxm.s f19, f20, f18
csrrs x19, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x18, x13
feq.d x19, f18, f18
csrrs x15, fflags, x0
li x9, 2415919045
amoand.d.aqrl x19, x15, (x9)
li x9, 2415919033
amoxor.w x18, x17, (x9)
bclr x14, x18, x16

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