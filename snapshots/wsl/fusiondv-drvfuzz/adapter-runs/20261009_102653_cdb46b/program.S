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
li x13, 0x395704c041c7ba32
li x14, 0xff8c8e2b61188e84
li x15, 0x1c03b1977071b8cd
li x16, 0x64efcb163b79d43e
li x17, 0x96905971b8135d22
li x18, 0xcb35c7ff4cd72b98
li x19, 0x5a110ff0b318c9a3
li x20, 0xe4990dde8823898d
li x8, 0xca6d7d29a7130cc1
fmv.d.x f13, x8
li x8, 0xaf9d8fac83a5975c
fmv.d.x f14, x8
li x8, 0xc28786eca3ba5248
fmv.d.x f15, x8
li x8, 0xc7d50aaf53bcb7a9
fmv.d.x f16, x8
li x8, 0xc53308ff9aa0c004
fmv.d.x f17, x8
li x8, 0x19f8e006ef0af764
fmv.d.x f18, x8
li x8, 0x282a8f940acd2e1b
fmv.d.x f19, x8
li x8, 0xf744f7b76861d58
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x99ffca93eee4a25c
sd x10, 0(x9)
li x10, 0x524a3940586ebb52
sd x10, 8(x9)
li x10, 0xa3f529edb8f51198
sd x10, 16(x9)
li x10, 0x8ae7ca0395f7f11c
sd x10, 24(x9)
li x10, 0x9dbb68c738f970b4
sd x10, 32(x9)
li x10, 0x81499b49890f012d
sd x10, 40(x9)
li x10, 0xd7db42548c013725
sd x10, 48(x9)
li x10, 0x4033ca4bad5aea20
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x17, x20, -572
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x13, x15
feq.d x17, f18, f17
csrrs x20, fflags, x0
fence.i
fcvt.d.s f17, f14
csrrs x13, fflags, x0
subw x18, x20, x19
mulw x16, x19, x14
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x17, 8(x10)
div x17, x13, x16
li x11, 2415919063
amomax.w.rl x18, x19, (x11)
c.ebreak
sltiu x19, x20, -1406
li x11, 2415919063
amoadd.d.aqrl x18, x13, (x11)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x17, x13, (x8)
li x17, 1 # SDModel boundary_value: integer boundary operand
bseti x13, x17, 19
bclri x14, x17, 58
li x8, 2415919058
flw f15, 8(x8)
csrrs x15, fflags, x0
li x2, 2415919057
c.swsp x14, 0(sp)
sh3add x19, x16, x15
li x9, 2415919056
amoxor.d.rl x19, x15, (x9)
fleq.s x20, f13, f19
csrrs x15, fflags, x0
fcvt.w.s x14, f19, dyn
csrrs x18, fflags, x0
fcvt.d.wu f17, x14
csrrs x14, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x18, x17
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x17, x20, (x11)
fmaxm.s f18, f19, f19
csrrs x15, fflags, x0
li x12, 2415919058
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x16, x13, (x12)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x16, x20, x15
c.lui x17, 0x19
bset x19, x19, x18
fli.s f19, 0.375
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919043
amoadd.w.rl x13, x16, (x11)
fcvt.l.s x14, f17, dyn
csrrs x18, fflags, x0
fminm.s f13, f15, f19
csrrs x20, fflags, x0
li x9, 2415919047
fsw f13, 10(x9)
csrrs x13, fflags, x0
addi x15, x16, -107
fmsub.d f13, f15, f19, f14, rdn
csrrs x19, fflags, x0
fmaxm.d f14, f18, f16
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.mv x16, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919041
amoor.d.aqrl x20, x15, (x11)
c.ebreak
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x15, x18, x16
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 3(x10)
li x19, 0 # SDModel boundary_value: integer boundary operand
and x13, x19, x14
fleq.d x20, f14, f20
csrrs x17, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x13, 16(x8)
fleq.d x20, f16, f14
csrrs x19, fflags, x0
slliw x18, x13, 12
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x14, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.xor x13, x14
fcvt.w.d x16, f13, dyn
csrrs x16, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
zext.h x19, x13
fcvt.lu.s x19, f14, rne
csrrs x13, fflags, x0
li x10, 2415919063
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x16, x20, (x10)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x18, x14
li x9, 2415919072
lh x14, 10(x9)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x19, x20
fence.i
c.srli x14, 51
fcvtmod.w.d x20, f19, rtz
csrrs x14, fflags, x0
fleq.s x16, f15, f15
csrrs x19, fflags, x0
fltq.s x17, f13, f19
csrrs x14, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
ori x16, x19, 463
li x11, 2415919040
amoor.w.aqrl x15, x15, (x11)
li x16, 0 # SDModel boundary_value: integer boundary operand
ori x20, x16, 822
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x17, x19, x16
clz x13, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f16, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
srai x18, x20, 55
li x2, 2415919037
c.swsp x20, 12(sp)
li x13, -1 # SDModel boundary_value: integer boundary operand
clz x15, x13
li x16, 1 # SDModel boundary_value: integer boundary operand
bext x15, x16, x17
cpop x18, x13
zext.h x15, x17
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x20, x20, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f13, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f20, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
flt.d x15, f17, f17
csrrs x17, fflags, x0
bset x17, x13, x13
fence.i
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x20, x20, 32
li x9, 2415919041
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x16, x16, (x9)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x11, 2415919037
li x20, 1 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x20, x18, (x11)
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 1(x9)
csrrs x15, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
ctzw x13, x14
fsgnj.d f17, f17, f18
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f15, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919044
sd x15, 5(x12)
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x18, x13
sh3add x19, x14, x20
li x20, 2
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x14, fflags, x20
fcvt.l.d x17, f13, rup
csrrs x16, fflags, x0
fence.i
c.sub x13, x15
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x19, x19, 2
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f14, f17, f14, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x15, x18, 1841
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x15, x14, 31
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.aq x20, x13, (x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f18, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fadd.s f16, f16, f17, dyn
csrrs x14, fflags, x0
li x10, 2415919060
fld f20, 3(x10)
csrrs x14, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x20, 3
fmul.s f17, f13, f16, dyn
csrrs x18, fflags, x0
fmv.w.x f17, x15
csrrs x14, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
addi x19, x18, -720
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x13, -6
fmul.d f19, f16, f17, rdn
csrrs x15, fflags, x0
fmax.d f14, f19, f15
csrrs x20, fflags, x0
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 12(x9)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x17, x18, 63
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x14, 0(x11)
li x10, 2415919057
amoadd.w.rl x20, x16, (x10)
remuw x13, x14, x20
bset x19, x17, x16
fli.s f20, 0x1.0p-15
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 3121724995 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f20, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
bexti x18, x18, 23
fcvt.s.l f19, x20, rne
csrrs x19, fflags, x0
li x2, 2415919062
c.ldsp x17, 8(sp)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f15, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x16, x13, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.wu.d x14, f13, rdn
csrrs x18, fflags, x0
fclass.d x13, f17
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x16, x14, 17
addi x18, x14, 1801
fltq.s x19, f17, f17
csrrs x20, fflags, x0
li x10, 2415919070
amomaxu.w.aqrl x18, x13, (x10)
divuw x14, x19, x20
li x11, 2415919055
c.sw x15, 8(x11)
divuw x17, x13, x19
fmv.x.d x18, f19
csrrs x18, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x17, x18, (x10)
csrrci x18, dscratch1, 11
sext.b x17, x20
li x8, 2415919037
c.sw x13, 0(x8)
c.slli x16, 19
mulhu x17, x19, x18
fadd.s f17, f19, f18, rmm
csrrs x16, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x13, x20, x15
li x14, 0 # SDModel boundary_value: integer boundary operand
srli x16, x14, 11
ctz x13, x19
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 8(x8)
c.nop
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f17, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.d.l f16, x16, rmm
csrrs x20, fflags, x0
sh1add x20, x14, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x18, x14, (x9)
fsub.s f13, f20, f15, rmm
csrrs x16, fflags, x0
divuw x18, x19, x14
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 4(x8)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x16, -21
fcvt.s.l f14, x15, rdn
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x19, x13
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x16, x20, x20
fclass.s x20, f17
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x15, 30
li x8, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 2(x8)
rem x15, x19, x13
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x10)
fmaxm.s f15, f15, f14
csrrs x15, fflags, x0
fcvt.lu.d x18, f16, dyn
csrrs x20, fflags, x0
li x11, 2415919034
amoadd.d x16, x16, (x11)
sh1add.uw x16, x18, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f19, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919063
fsd f14, 8(x12)
csrrs x20, fflags, x0
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 13(x9)
slti x14, x14, 1957
li x8, 2415919037
amoxor.w.aqrl x17, x16, (x8)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
bext x18, x14, x20
fcvt.l.d x17, f13, rdn
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
srliw x16, x20, 20
fmaxm.s f20, f14, f14
csrrs x15, fflags, x0
maxu x16, x18, x19
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x18, x17
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x18, x20
add.uw x14, x17, x13
li x10, 2415919033
fsd f17, 3(x10)
csrrs x16, fflags, x0
fmin.d f13, f18, f14
csrrs x14, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
srl x17, x15, x14
li x15, -1 # SDModel boundary_value: integer boundary operand
srli x14, x15, 27
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x17, x18, (x10)
fcvt.s.w f19, x19, rdn
csrrs x14, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
ctzw x17, x18
froundnx.d f14, f14, rmm
csrrs x20, fflags, x0
li x8, 2415919071
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x17, x15, (x8)
flt.s x20, f15, f17
csrrs x16, fflags, x0
ctzw x19, x17
fmadd.s f14, f15, f18, f16, dyn
csrrs x17, fflags, x0
fmax.s f14, f15, f16
csrrs x16, fflags, x0
li x10, 2415919058
lbu x19, 1(x10)
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x20, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f18, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
sh3add.uw x20, x18, x13
li x15, 1 # SDModel boundary_value: integer boundary operand
addw x18, x15, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x16, dyn
csrrs x13, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x13, x20, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f13, f19, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
max x15, x19, x18
li x8, 2415919041
amomin.w x16, x19, (x8)
bexti x19, x19, 13
c.subw x14, x15
fsgnjx.s f17, f17, f13
csrrs x17, fflags, x0
c.nop
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f20, f16, f17, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
andi x17, x16, 880
li x14, 1 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
bclr x18, x15, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f17, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919042
amoand.d.aqrl x18, x16, (x10)
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x20, 1 # SDModel boundary_value: integer boundary operand
mulh x20, x20, x13
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x16, x19, x17
fleq.s x15, f18, f18
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x20, x15, x16
c.nop
li x18, -1 # SDModel boundary_value: integer boundary operand
add x19, x18, x20
fcvt.wu.s x20, f16, dyn
csrrs x16, fflags, x0
remuw x20, x19, x16
li x12, 2415919050
fsd f20, 8(x12)
csrrs x15, fflags, x0
remw x16, x19, x13
fmadd.s f15, f13, f18, f16, dyn
csrrs x13, fflags, x0
feq.s x18, f14, f14
csrrs x15, fflags, x0
or x18, x20, x18
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x15, x15, x18
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x13, dyn
csrrs x20, fflags, x0
fmv.w.x f16, x16
csrrs x20, fflags, x0
slli.uw x17, x14, 14
li x15, -1 # SDModel boundary_value: integer boundary operand
c.andi x15, 20
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x20, x20
max x16, x16, x18
li x8, 2415919067
ld x13, 4(x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f20, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x14, 22
li x11, 2415919037
fsw f14, 14(x11)
csrrs x19, fflags, x0
li x11, 2415919067
lbu x19, 1(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f14, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.d f20, 0.5
csrrs x15, fflags, x0
li x12, 2415919062
amomax.d x14, x20, (x12)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x19, -7
li x2, 2415919035
c.ldsp x17, 0(sp)
li x9, 2415919049
amoor.d.aqrl x19, x18, (x9)
fcvt.s.w f20, x18, dyn
csrrs x17, fflags, x0
li x10, 2415919058
amomaxu.w.aqrl x16, x17, (x10)
li x8, 2415919038
amomin.d.rl x18, x14, (x8)
fmaxm.d f13, f20, f14
csrrs x16, fflags, x0
fadd.d f14, f16, f17, dyn
csrrs x16, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
or x15, x20, x15
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x19, rtz
csrrs x18, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x15, x16, (x8)
fmsub.d f19, f15, f15, f17, rup
csrrs x20, fflags, x0
c.and x15, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f16, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
bclr x19, x18, x13
c.andi x13, 11
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 0(sp)
fleq.d x16, f13, f20
csrrs x19, fflags, x0
li x9, 2415919048
amomax.w.rl x17, x19, (x9)
fle.s x13, f20, f13
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f20, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x17, x18, (x11)
fcvt.d.l f15, x17, dyn
csrrs x18, fflags, x0
li x11, 2415919038
lh x14, 8(x11)
fence.i
rem x13, x19, x17
srlw x19, x15, x18
flt.d x17, f18, f19
csrrs x19, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.rl x14, x14, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f17, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f16, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.ebreak
fcvt.l.s x14, f15, rtz
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
slti x20, x16, 586
fleq.s x19, f18, f19
csrrs x18, fflags, x0
fmsub.s f18, f20, f18, f18, dyn
csrrs x17, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x13, x16, x19
fsgnj.s f19, f15, f20
csrrs x13, fflags, x0
li x9, 2415919043
amoadd.d.rl x14, x18, (x9)
li x19, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x19, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
c.or x14, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f13, f17, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
mulh x20, x16, x17
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 16(sp)
fnmsub.d f13, f19, f18, f17, rup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f15, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x20, x16
fsgnjn.s f14, f15, f18
csrrs x20, fflags, x0
fdiv.d f20, f16, f17, dyn
csrrs x15, fflags, x0
fence.i
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x20, dyn
csrrs x18, fflags, x0
sllw x14, x17, x18
fcvt.d.w f14, x19
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1302163731 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 3998971905 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f14, f15, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpop x16, x16
li x17, -1 # SDModel boundary_value: integer boundary operand
maxu x13, x17, x13
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x14, 15
c.sub x14, x13
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x17, 6(x9)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x20, x13, 1521
bext x15, x15, x19
or x20, x16, x18
fcvt.d.l f14, x19, rdn
csrrs x18, fflags, x0
add.uw x16, x17, x15
sraw x19, x20, x18
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x13, 12(x11)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x19, x19, x15
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x13, x20, x18
bseti x18, x17, 57
rem x19, x14, x16
fence.i
fnmsub.d f20, f16, f18, f15, dyn
csrrs x18, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x20, x13
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x18, 0(x10)
fleq.s x18, f14, f19
csrrs x14, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x16, x14, x16
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x15, 9
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x15, x17
csrrwi x16, cycle, 27
fsqrt.s f16, f16, rtz
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fclass.d x16, f19
csrrs x17, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x16, x16
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x14
csrrs x15, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x17
csrrs x17, fflags, x0
li x11, 2415919041
amoand.d x14, x16, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f19, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnj.s f14, f19, f16
csrrs x16, fflags, x0
li x9, 2415919042
fld f20, 4(x9)
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f16, f17, f19, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
addiw x13, x15, 1598
sltiu x20, x15, -791
fnmsub.s f18, f16, f17, f16, rmm
csrrs x18, fflags, x0
li x8, 2415919059
amomax.d.rl x17, x19, (x8)
fence.i
fence.i
li x9, 2415919061
amoand.d x19, x14, (x9)
li x13, 1 # SDModel boundary_value: integer boundary operand
c.mv x13, x13
fminm.s f16, f14, f20
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f16, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.subw x15, x14
fence.i
fminm.s f14, f16, f16
csrrs x20, fflags, x0
fsqrt.d f18, f20, rdn
csrrs x20, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x15, -24
c.srli x14, 31
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 4(sp)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f16, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
flt.s x14, f18, f13
csrrs x16, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x19, x19
li x9, 2415919044
amomax.d.aq x20, x20, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f16, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvtmod.w.d x16, f20, rtz
csrrs x18, fflags, x0
ctz x13, x19
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x15, -30
fcvt.d.w f18, x20
csrrs x18, fflags, x0
fence.i
fround.s f17, f13, rdn
csrrs x16, fflags, x0
fcvt.s.w f15, x17, dyn
csrrs x13, fflags, x0
froundnx.s f16, f15, rne
csrrs x19, fflags, x0
srliw x17, x16, 5
addw x17, x15, x13
cpop x13, x13
li x13, -1 # SDModel boundary_value: integer boundary operand
cpop x15, x13
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
slti x13, x19, 1127
fminm.d f19, f17, f18
csrrs x15, fflags, x0
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x17, x17
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x18, x17
ori x19, x13, 1793
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f14, f16, f17, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.d f17, f17, f13
csrrs x16, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sext.h x16, x15
li x20, 1 # SDModel boundary_value: integer boundary operand
c.mv x18, x20
fltq.d x15, f18, f14
csrrs x15, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x14, x18, 14
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x20, x14, 6
li x10, 2415919062
sb x20, 15(x10)
li x15, -1 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x15, x18
c.lui x19, 0x1e
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 16(x9)
srli x13, x20, 62
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x15, x15, 32
fcvt.d.l f14, x13, dyn
csrrs x13, fflags, x0
li x12, 2415919059
amomin.w.aq x18, x19, (x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 1530829136988639040
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrw x18, dscratch0, x18
bexti x13, x14, 4
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x16, x13, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f19, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x18, x20, (x11)
c.and x15, x15
sllw x15, x15, x16
fence iw, or
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add x20, x15, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x14, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -5168454906739335670 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4880481704257400157 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f18, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
min x13, x16, x20
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 11(x10)
csrrs x18, fflags, x0
sraw x17, x13, x16
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
xor x18, x14, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f14, f13, f19, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x20, x14
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f18, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
sra x18, x16, x18
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 7(x8)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x17, x13, (x8)
clz x19, x16
zext.h x17, x16
addiw x13, x19, 927
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x16, 15(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f19, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f20, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 13(x10)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x13, x18, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f13, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
or x17, x20, x17
li x16, -1 # SDModel boundary_value: integer boundary operand
c.addi x16, 1
li x16, 1 # SDModel boundary_value: integer boundary operand
sh2add x17, x16, x15
c.li x14, -20
fcvt.wu.d x13, f20, dyn
csrrs x14, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x14, x13, x16
fclass.d x20, f18
csrrs x13, fflags, x0
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 3(x9)
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
mul x17, x19, x20
li x12, 2415919055
lb x13, 14(x12)
bexti x16, x20, 41
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.b x18, x13
fsgnjx.s f17, f18, f20
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x13, x15, x18
fnmadd.s f15, f15, f14, f20, rtz
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f16, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 16(x8)
csrrs x16, fflags, x0
fence.i
li x8, 2415919052
c.sw x13, 8(x8)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x13, x13
li x10, 2415919050
fld f18, 10(x10)
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 5952676508934782252 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f13, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 10(x8)
fminm.d f18, f20, f19
csrrs x15, fflags, x0
li x10, 2415919059
ld x19, 15(x10)
li x2, 2415919065
c.sdsp x15, 0(sp)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x14, x19
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x20, x16, (x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f14, f15, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x20, x20, (x9)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x19, x20, x17
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x15, 14(x12)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x17, x13, -838
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x13, x20, -148
fsgnj.s f17, f15, f13
csrrs x20, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x18, x13, -1773
li x17, 1 # SDModel boundary_value: integer boundary operand
addiw x20, x17, -1539
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x15, x17, 4
fltq.d x19, f17, f20
csrrs x17, fflags, x0
sh1add x14, x18, x19
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x17, 1(x8)
fence.i
slli x17, x18, 39
fence.i
addiw x20, x13, -813
srl x18, x18, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f15, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x14, x19, x16
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x13, x13, x13
ctzw x19, x15
li x12, 2415919032
amoadd.d.aqrl x17, x19, (x12)
clz x17, x16
cpop x13, x14
srl x13, x16, x14
li x14, 0 # SDModel boundary_value: integer boundary operand
mulh x13, x14, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f14, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
sllw x19, x20, x18
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x14, 3(x12)
fmsub.s f13, f17, f13, f14, rdn
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f19, f18, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
c.xor x14, x13
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x19, x16, x18
fmul.d f18, f15, f16, rup
csrrs x19, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x19
csrrs x18, fflags, x0
c.nop
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x20, x14, 22
li x11, 2415919042
fld f15, 14(x11)
csrrs x19, fflags, x0
div x20, x20, x18
li x13, 0 # SDModel boundary_value: integer boundary operand
addw x16, x13, x16
fsqrt.d f19, f20, dyn
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.tso
li x15, 1 # SDModel boundary_value: integer boundary operand
binv x20, x15, x15
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x18, x19
fcvtmod.w.d x19, f16, rtz
csrrs x18, fflags, x0
mulw x17, x15, x14
fence w, rw
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f18, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
add.uw x14, x15, x17
fmul.d f20, f13, f14, dyn
csrrs x13, fflags, x0
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 4(x10)
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
c.or x13, x14
fcvt.lu.s x13, f20, rup
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x14, 11
fence.i
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x16, x19
li x14, 1 # SDModel boundary_value: integer boundary operand
orc.b x14, x14
li x9, 2415919066
c.lw x14, 8(x9)
flt.d x20, f14, f16
csrrs x20, fflags, x0
min x13, x17, x15
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
clz x19, x16
fadd.d f19, f19, f20, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f14, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
zext.h x14, x19
c.addi x16, 5
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 12(x12)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x18, x20
li x8, 2415919067
lw x13, 8(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fminm.d f15, f13, f14
csrrs x13, fflags, x0
c.mv x13, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnjn.s f13, f19, f13
csrrs x18, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x13, x14
fmin.s f19, f13, f16
csrrs x15, fflags, x0
c.li x18, -26
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f15, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fnmsub.s f19, f13, f13, f15, rdn
csrrs x13, fflags, x0
c.or x13, x15
li x12, 2415919047
sw x17, 9(x12)
flt.d x20, f20, f16
csrrs x20, fflags, x0
mul x17, x15, x18
li x9, 2415919066
lwu x18, 6(x9)
li x16, -1 # SDModel boundary_value: integer boundary operand
slli x17, x16, 15
li x17, 81
csrrc x13, fcsr, x17
fsgnjn.d f15, f16, f19
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f13, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fdiv.s f16, f19, f20, dyn
csrrs x15, fflags, x0
fence.i
c.ebreak
csrrci x19, mtval, 6
fminm.d f18, f16, f13
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
sub x19, x15, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f17, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919055
sd x20, 10(x12)
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x14, 16(x11)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x16, x16, (x11)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x15, x14, -1499
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x20, x14
li x13, -8800185784057510178
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x14, mtval, x13
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x17, x17
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x17, x20
clz x13, x20
remw x18, x16, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f13, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919038
amoor.w.rl x15, x15, (x10)
srl x19, x15, x15
fmax.d f13, f20, f15
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f16, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f20, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f19, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
sub x14, x16, x20
li x18, 0 # SDModel boundary_value: integer boundary operand
bext x14, x18, x17
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x19, x18, (x10)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclri x20, x19, 50
fmv.x.d x13, f17
csrrs x17, fflags, x0
sra x17, x20, x20
li x9, 2415919036
amoxor.w.rl x14, x13, (x9)
fsqrt.d f14, f20, rmm
csrrs x13, fflags, x0
c.xor x13, x15
li x20, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x20, x20
ori x20, x16, 1802
fdiv.d f19, f16, f19, rtz
csrrs x16, fflags, x0
fcvt.w.d x14, f19, rne
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f15, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 8(sp)
li x20, -1769677190540911943
csrrc x17, dscratch0, x20
bset x19, x18, x15
li x8, 2415919061
amoswap.w.aqrl x18, x18, (x8)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x16, x15, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f15, f14, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulw x18, x18, x15
li x8, 2415919047
amomin.d.aq x19, x16, (x8)
addiw x16, x15, 758
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f19, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x15, x16, 34
and x15, x13, x16
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f15, 13(x8)
csrrs x13, fflags, x0
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x11, 2415919052
amomaxu.w.aq x15, x19, (x11)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 8(sp)
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x16, dyn
csrrs x18, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.rl x18, x13, (x10)
fsgnj.d f19, f17, f17
csrrs x20, fflags, x0
fcvt.s.lu f14, x18, rmm
csrrs x13, fflags, x0
c.sub x15, x14
divu x14, x14, x20
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x18, x17, (x8)
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x15, rdn
csrrs x17, fflags, x0
fadd.d f14, f18, f15, rmm
csrrs x20, fflags, x0
min x15, x17, x13
fmax.s f13, f13, f13
csrrs x15, fflags, x0
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 13(x9)
csrrs x19, fflags, x0
binvi x15, x18, 5
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f14, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
and x14, x19, x14
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x8)
fence.i
li x20, 0 # SDModel boundary_value: integer boundary operand
sub x18, x20, x13
feq.s x20, f15, f18
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x20, x14, (x10)
fmin.d f20, f20, f13
csrrs x19, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x16, x18
maxu x15, x15, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.andi x15, 3
li x12, 2415919065
lh x13, 12(x12)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sll x19, x14, x17
srliw x15, x16, 3
li x2, 2415919044
c.ldsp x16, 0(sp)
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
sltu x17, x20, x15
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x13, rne
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f17, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.d.l f13, x14, dyn
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f15, f14, f13, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 11(x11)
csrrs x14, fflags, x0
c.addiw x15, 10
fltq.s x17, f14, f17
csrrs x13, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x17, x19
li x11, 2415919048
lhu x17, 12(x11)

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