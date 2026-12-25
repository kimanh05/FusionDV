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
li x13, 0x376e127a4fa1259f
li x14, 0x89975ea4194a46b5
li x15, 0x713c51da0085f3c8
li x16, 0xb1267f70cdd9d179
li x17, 0xadf04494b09664aa
li x18, 0x7c2fa41a5c88735e
li x19, 0x3a08c5e33c8f69c2
li x20, 0x6a4048062defaced
li x8, 0x4fdceb0f8b08967b
fmv.d.x f13, x8
li x8, 0x29bb18a3860459ad
fmv.d.x f14, x8
li x8, 0x2e5eda0ac189d1fb
fmv.d.x f15, x8
li x8, 0x6221ad7e480aaa47
fmv.d.x f16, x8
li x8, 0x7ed2f904ce1dfc61
fmv.d.x f17, x8
li x8, 0x1f3199513d033e10
fmv.d.x f18, x8
li x8, 0xb88dbd90f17a2bf4
fmv.d.x f19, x8
li x8, 0x77b414acef4db695
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x28aaf296799f7c0e
sd x10, 0(x9)
li x10, 0xedb4f5e85e64757c
sd x10, 8(x9)
li x10, 0x11a96630a98be50d
sd x10, 16(x9)
li x10, 0xcc856704776fe5a2
sd x10, 24(x9)
li x10, 0x2c1fbd0cc6cbab1
sd x10, 32(x9)
li x10, 0xc3c548570c68e5b
sd x10, 40(x9)
li x10, 0xd0016fccb2f80853
sd x10, 48(x9)
li x10, 0xc8706e54b1b8db74
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -922729751212902865 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -633787171050982496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f19, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x16, x18, x15
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 7(x8)
binv x19, x19, x18
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x16, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f18, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
and x19, x13, x15
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x18, x16, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
fle.s x15, f17, f17
csrrs x16, fflags, x0
bexti x18, x20, 21
mulh x18, x13, x19
c.subw x13, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x13, -1
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f19, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 0(x12)
c.ebreak
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x15, x15, x16
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
maxu x19, x17, x18
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x20, x13, (x12)
li x20, 0 # SDModel boundary_value: integer boundary operand
sraw x17, x20, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f18, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x17, x20, (x12)
li x9, 2415919034
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x20, x13, (x9)
fle.s x14, f15, f15
csrrs x15, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x11, 2415919035
fsw f18, 13(x11)
csrrs x19, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x20, x20
fli.s f16, 2.5
csrrs x19, fflags, x0
fdiv.d f19, f15, f13, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f20, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x19, x18, x17
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x13, x17
sh1add.uw x13, x19, x19
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x19, 0(x8)
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f14, 14(x10)
csrrs x15, fflags, x0
mulhsu x20, x19, x17
c.or x14, x14
fence.tso
li x18, 0 # SDModel boundary_value: integer boundary operand
or x15, x18, x14
fmadd.d f18, f16, f15, f15, dyn
csrrs x13, fflags, x0
li x11, 2415919072
li x16, -1 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x16, x18, (x11)
fence.i
fsqrt.d f17, f13, rup
csrrs x17, fflags, x0
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 13(x11)
li x8, 2415919065
fld f16, 3(x8)
csrrs x19, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x16, x17
li x10, 2415919040
amoswap.d.aq x14, x14, (x10)
li x18, -1 # SDModel boundary_value: integer boundary operand
sext.h x13, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sext.h x18, x16
fdiv.d f14, f20, f14, rmm
csrrs x17, fflags, x0
sh2add.uw x17, x16, x19
c.ebreak
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x13, x16
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.rl x13, x19, (x8)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x14, x20, -1195
fsgnj.s f17, f18, f14
csrrs x19, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x17, x14, x15
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 8(sp)
li x15, 0 # SDModel boundary_value: integer boundary operand
or x20, x15, x19
mulw x16, x18, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x18, x13, x14
li x14, -1 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x14, rdn
csrrs x20, fflags, x0
fdiv.d f20, f18, f14, rmm
csrrs x17, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x13, 12
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f20, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919036
li x19, 1 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x19, x15, (x11)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x19, x14
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x20, x14, 1081
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f19, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 9(x11)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x19, x19, x20
fsqrt.s f20, f20, rdn
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x13, x13, x16
clz x15, x17
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 0(sp)
li x9, 2415919051
li x15, 1 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x15, x14, (x9)
li x10, 2415919041
sd x16, 5(x10)
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x16, x13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x13, 27
fsub.s f17, f13, f19, dyn
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
xor x17, x15, x16
fli.s f20, 256.0
csrrs x14, fflags, x0
fmadd.s f13, f19, f19, f20, dyn
csrrs x18, fflags, x0
fadd.d f17, f15, f20, dyn
csrrs x19, fflags, x0
li x10, 2415919044
lb x19, 2(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f17, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnj.s f13, f13, f19
csrrs x13, fflags, x0
fadd.d f14, f13, f19, rmm
csrrs x19, fflags, x0
fmin.d f15, f19, f14
csrrs x19, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sh2add x18, x17, x17
orc.b x19, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f20, f18, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f19, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fli.s f14, 1.5
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x13, x14, x17
li x19, -1 # SDModel boundary_value: integer boundary operand
sraw x13, x19, x14
li x11, 2415919069
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x18, x16, (x11)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x20, 12
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x18, x13, x17
fclass.s x19, f19
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f17, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f13, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f20, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.tso
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x19, rne
csrrs x15, fflags, x0
sra x17, x19, x16
c.lui x17, 0xfffea
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 16(x10)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x20, x13
li x20, -1571285612341920199
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x15, mscratch, x20
fmsub.d f20, f14, f18, f18, rtz
csrrs x16, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x20, x17
fleq.d x19, f18, f17
csrrs x17, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x20, x13
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x13, x16, (x11)
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f20, 10(x10)
csrrs x16, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x20, x18
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f17, f15, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f16, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x18, x15, x15
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.rl x16, x17, (x11)
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 9(x8)
csrrs x19, fflags, x0
sh3add x14, x15, x14
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x20, x20
fence.i
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x15, x15
fsgnjn.d f19, f14, f19
csrrs x20, fflags, x0
fsgnjn.s f13, f19, f19
csrrs x15, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
minu x20, x18, x14
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x14, 8(sp)
sllw x20, x15, x13
fmul.d f20, f16, f20, dyn
csrrs x19, fflags, x0
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x16, x16
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x17, x13, (x10)
add x13, x16, x17
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add x20, x20, x16
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x16, x20, 10
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x14, x17
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x14, x17
bseti x19, x16, 8
li x17, -1 # SDModel boundary_value: integer boundary operand
mulhsu x15, x17, x18
fsgnj.s f14, f18, f15
csrrs x14, fflags, x0
li x10, 2415919032
lw x20, 14(x10)
fsgnjx.s f18, f17, f15
csrrs x14, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
cpop x19, x13
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 10(x12)
remw x18, x15, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f17, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.d f19, f15, f20
csrrs x13, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
ori x16, x20, 1429
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f18, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1150366014821052188 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -6377432993433151765 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f16, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmin.s f18, f16, f17
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f16, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 10(x8)
csrrs x15, fflags, x0
fleq.d x13, f13, f17
csrrs x19, fflags, x0
sll x18, x20, x13
fnmadd.d f13, f13, f19, f19, rmm
csrrs x15, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x15, x13
lui x19, 237568
li x14, -1 # SDModel boundary_value: integer boundary operand
sraiw x14, x14, 30
c.srli x14, 40
li x12, 2415919044
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x18, x14, (x12)
sll x13, x16, x17
li x11, 2415919038
li x16, 1 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x16, x16, (x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f16, f17, f13, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f13, f15, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x13, 31
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x20, x14, x17
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x15, x17
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 13(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.sub x13, x14
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 4(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.lu.d x18, f17, rup
csrrs x15, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x13, x17, x19
li x20, 0 # SDModel boundary_value: integer boundary operand
bclri x15, x20, 15
li x9, 2415919066
amominu.w x19, x14, (x9)
li x13, 1 # SDModel boundary_value: integer boundary operand
and x17, x13, x13
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x17, x15, x20
fence.i
li x19, -1 # SDModel boundary_value: integer boundary operand
slli x13, x19, 26
fmaxm.s f18, f18, f17
csrrs x14, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 8(x11)
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 15(x10)
divu x18, x18, x18
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x16, x13, 52
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x16, x13, x19
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x18, x13, x20
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x16, x20
fmul.s f15, f20, f20, rmm
csrrs x19, fflags, x0
sh1add.uw x15, x14, x16
sllw x19, x17, x20
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 7(x10)
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
addw x18, x14, x16
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x16, 14(x12)
li x14, 0 # SDModel boundary_value: integer boundary operand
mulhsu x13, x14, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f13, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fence orw, w
c.addiw x19, -11
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x17, x19, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f13, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f19, f16, f15, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
clz x15, x20
fleq.s x17, f15, f14
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f20, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x13, x17
fence.tso
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 4(x8)
fnmsub.s f18, f13, f17, f20, rdn
csrrs x18, fflags, x0
fmaxm.s f16, f20, f15
csrrs x15, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x20, x16, (x12)
fcvt.l.s x19, f14, dyn
csrrs x15, fflags, x0
c.li x20, 13
li x20, -1 # SDModel boundary_value: integer boundary operand
bset x20, x20, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f13, f20, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x14, x15, (x9)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x13
csrrs x17, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x16, 1 # SDModel boundary_value: integer boundary operand
sra x18, x16, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f15, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnj.d f19, f19, f18
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
or x15, x13, x15
li x11, 2415919060
fsd f13, 6(x11)
csrrs x16, fflags, x0
li x12, 2415919043
fld f16, 13(x12)
csrrs x14, fflags, x0
sra x19, x18, x16
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x13, dyn
csrrs x15, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x15, x18, (x10)
fcvt.wu.s x14, f17, rdn
csrrs x19, fflags, x0
c.nop
sraw x18, x13, x15
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x16, x13, -1476
li x17, 0 # SDModel boundary_value: integer boundary operand
sraiw x16, x17, 0
li x16, 0 # SDModel boundary_value: integer boundary operand
sub x13, x16, x16
li x14, -1 # SDModel boundary_value: integer boundary operand
add.uw x18, x14, x14
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x13, x19, (x8)
li x18, 0 # SDModel boundary_value: integer boundary operand
binvi x15, x18, 60
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f13, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x19, x15, (x10)
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x16, 4(sp)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f20, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x9, 2415919042
fld f15, 16(x9)
csrrs x14, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
binvi x17, x20, 33
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
bset x17, x15, x20
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x19, x20, x15
fsgnjn.s f18, f16, f14
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f14, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
sltu x20, x20, x19
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x20, x14, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f19, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.d f13, f19, f20
csrrs x20, fflags, x0
fence.i
sh2add x20, x20, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f14, f18, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x19, rmm
csrrs x18, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x17, x14, 15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x20, x17, (x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f13, f16, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x16, 6(x11)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x17, rne
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f19, f13, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
min x20, x16, x16
li x14, -1 # SDModel boundary_value: integer boundary operand
sh2add x18, x14, x17
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x13, x19, 23
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f18, 2(x8)
csrrs x17, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x20, x16, x19
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x15, x16, x18
li x17, -1 # SDModel boundary_value: integer boundary operand
sext.b x18, x17
fmsub.s f20, f20, f16, f15, dyn
csrrs x19, fflags, x0
fnmadd.s f14, f18, f18, f17, rup
csrrs x18, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x13, x16, x13
li x9, 2415919038
amominu.w.aq x16, x19, (x9)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x20, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 7(x9)
li x10, 2415919064
amominu.w.rl x16, x14, (x10)
remu x13, x20, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f15, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x17, x14
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x19, x13, (x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x18, 16(sp)
fcvt.lu.d x14, f18, rup
csrrs x19, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x13, 16(sp)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x18, rmm
csrrs x19, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x16, x15
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x19, x20, 19
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x18, rup
csrrs x20, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x20, x16
fence.i
mul x13, x16, x18
fmaxm.d f16, f17, f16
csrrs x18, fflags, x0
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x15, 9(x9)
flt.s x18, f19, f14
csrrs x13, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x20, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
zext.h x20, x16
fsgnjn.d f16, f13, f13
csrrs x18, fflags, x0
lui x14, 851968
fmaxm.s f16, f17, f13
csrrs x19, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x20, rtz
csrrs x17, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x16, x17
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 14(x9)
csrrs x14, fflags, x0
xori x19, x18, -1706
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.w f17, x19, dyn
csrrs x16, fflags, x0
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x19, 6(x12)
fence.i
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x19, x17, (x12)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x19, x18
li x14, 1107397900
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x13, dcsr, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x14, x15
li x18, 3513260405554984485
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x14, time, x18
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x15, 41
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
cpopw x18, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f15, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fclass.s x17, f18
csrrs x13, fflags, x0
fence ow, ow
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.rl x16, x14, (x10)
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x16, 4(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 12(x8)
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 1(x8)
csrrs x20, fflags, x0
li x11, 2415919043
amomin.d x17, x18, (x11)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f20, f18, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x11, 2415919062
sw x13, 6(x11)
fadd.d f20, f16, f16, rdn
csrrs x16, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x15, x17
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x18, x13, x17
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srai x14, 34
add x14, x13, x16
minu x15, x19, x16
li x12, 2415919056
sb x17, 13(x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f18, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x19, dyn
csrrs x18, fflags, x0
li x2, 2415919067
c.ldsp x19, 8(sp)
divu x20, x14, x14
xor x14, x15, x15
fsgnjx.s f17, f20, f20
csrrs x16, fflags, x0
fence.i
c.nop
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 16(sp)
fli.d f19, 3.0
csrrs x18, fflags, x0
sh1add x15, x17, x20
li x8, 2415919047
amomin.d x19, x18, (x8)
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f16, f19, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x11)
li x20, -1 # SDModel boundary_value: integer boundary operand
clz x15, x20
addiw x13, x20, -899
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x18, x17, (x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f13, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x18, 0 # SDModel boundary_value: integer boundary operand
cpopw x14, x18
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f13, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x16
csrrs x17, fflags, x0
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x14, 5(x8)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x13, x15, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919045
li x19, 0 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x19, x15, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x14, x15
fcvt.s.lu f15, x14, rtz
csrrs x18, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x16, x19, -1714
li x20, 1 # SDModel boundary_value: integer boundary operand
c.mv x16, x20
c.li x15, -17
fmadd.s f19, f17, f14, f16, rtz
csrrs x16, fflags, x0
fsqrt.d f18, f13, dyn
csrrs x20, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x16, x17, x15
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x19, x14, x19
fminm.s f18, f19, f13
csrrs x19, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sltiu x15, x20, -608
li x10, 2415919034
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x17, x16, (x10)
li x14, 1 # SDModel boundary_value: integer boundary operand
or x17, x14, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x20, x19, x13
li x13, -1 # SDModel boundary_value: integer boundary operand
c.or x13, x13
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x13, x16, (x9)
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f15, 15(x11)
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x15, x14, x14
fleq.d x19, f19, f18
csrrs x18, fflags, x0
li x11, 2415919053
c.sd x15, 0(x11)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
minu x18, x14, x14
addw x15, x16, x20
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x17, x16, (x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3995353139 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2627395964 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f16, f14, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919062
sw x14, 2(x9)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x16, x13, -1097
fmaxm.s f14, f19, f18
csrrs x19, fflags, x0
fli.s f18, 0x1.0p-4
csrrs x16, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
addi x17, x18, -1245
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 16(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f13, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x20, x18
li x17, 0 # SDModel boundary_value: integer boundary operand
add.uw x16, x17, x18
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
cpopw x14, x16
c.addi16sp sp, 16
fmin.s f17, f17, f17
csrrs x20, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sh1add x19, x16, x20
divuw x16, x16, x17
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x16, x13, 40
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f20, 16(x11)
csrrs x13, fflags, x0
fli.s f13, 0x1.0p-7
csrrs x17, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
binv x17, x15, x19
fcvt.d.l f19, x18, rdn
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f19, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x18, x13, (x11)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x18, x18, x19
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x19, 41
srliw x13, x17, 27
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x17, x13, x13
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 4(sp)
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 4(x11)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x19, x13, x15
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x13, x19, 32
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x14, rne
csrrs x17, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
mulhsu x15, x16, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f16, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f17, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
bset x16, x19, x20
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x15, x17, x18
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x18, rdn
csrrs x13, fflags, x0
srai x17, x15, 0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f20, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsub.d f13, f20, f18, rne
csrrs x14, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x20, x14
fmul.s f16, f16, f16, rdn
csrrs x14, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 12(sp)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x13, x17, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f18, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnjn.s f14, f14, f14
csrrs x17, fflags, x0
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x15, 2(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f13, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x20, x19, x14
li x8, 2415919038
amoadd.w.rl x14, x16, (x8)
c.mv x20, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f20, f13, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x11, 2415919058
lb x20, 14(x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f15, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.aq x17, x14, (x8)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x14, rne
csrrs x18, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 0(x9)
fleq.s x16, f13, f14
csrrs x17, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x16
csrrs x16, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x19, x15, -314
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x17, x17, (x8)
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 7(x9)
csrrs x16, fflags, x0
fmax.d f15, f13, f17
csrrs x18, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
clz x18, x15
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 12(x9)
fcvt.d.l f20, x19, dyn
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x14, x13, (x10)
fcvt.l.s x20, f20, dyn
csrrs x15, fflags, x0
li x12, 2415919036
lb x17, 11(x12)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x14
csrrs x15, fflags, x0
slliw x13, x13, 26
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
slt x16, x16, x16
li x2, 2415919059
c.sdsp x16, 16(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x16, x15
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x17, 6(x8)
bset x15, x18, x20
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x18, -2
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x16, x15, x18
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x20, x20, (x10)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f15, f18, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x17, x13
addi x15, x16, -1882
c.ebreak
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x18, x19, (x10)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f14, f16, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
flt.d x16, f13, f16
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
cpopw x14, x19
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x13, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x14, rup
csrrs x20, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x15, 29
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f15, f16, f13, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x14, x15, x14
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f19, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x16, x20, x13
li x17, 135
li x17, -1 # SDModel boundary_value: integer boundary operand
csrrc x13, fcsr, x17
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f18, 13(x8)
csrrs x17, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x19
csrrs x18, fflags, x0
slli.uw x20, x15, 50
li x18, 1 # SDModel boundary_value: integer boundary operand
srliw x20, x18, 15
c.subw x15, x14
sh1add x14, x15, x19
fcvt.s.wu f18, x14, rtz
csrrs x18, fflags, x0
zext.h x13, x15
li x16, 1033721684735427929
csrrw x19, dscratch0, x16
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x14, x19, 57
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpop x15, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f19, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x15, x13, 41
c.slli x13, 32
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 3(x9)
divu x20, x16, x15
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x18, x19, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmsub.d f19, f18, f18, f13, dyn
csrrs x15, fflags, x0
fcvt.l.d x19, f16, dyn
csrrs x20, fflags, x0
c.and x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x19, x16
binv x17, x15, x20
fmv.x.w x15, f15
csrrs x13, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
subw x15, x18, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f19, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919034
amomaxu.w.aqrl x18, x18, (x12)
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f18, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x20, x15, x19
divuw x13, x20, x14
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 16(x12)
c.li x16, -17
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x14, x17, 22
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmul.s f15, f14, f14, rtz
csrrs x18, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x16, x16, 7
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 16(x11)
bclr x14, x16, x20
c.and x14, x14
div x19, x15, x18
li x18, 1 # SDModel boundary_value: integer boundary operand
srlw x15, x18, x17
li x17, 1 # SDModel boundary_value: integer boundary operand
binv x19, x17, x17
li x11, 2415919064
lh x17, 16(x11)
binv x13, x15, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f15, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x14, 2(x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f14, f18, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f17, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsqrt.s f20, f13, rmm
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f16, f17, f14, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.ebreak
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 1(x9)
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 8(x10)
li x20, 0 # SDModel boundary_value: integer boundary operand
bseti x19, x20, 20
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x18, x20, 40
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f18, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
addw x20, x13, x18
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x20, x14, 37
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 8(sp)
li x11, 2415919059
amominu.d.aq x13, x13, (x11)
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x9)
fence.i
li x9, 2415919047
li x20, 0 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x20, x17, (x9)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x15, x14, x16
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 4(x12)
li x16, 139
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x16, fcsr, x16
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 8(x11)
csrrs x20, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
srliw x16, x16, 29
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x16, x18
li x17, 0 # SDModel boundary_value: integer boundary operand
mulhsu x15, x17, x13
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x18
csrrs x14, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
ori x15, x13, -1000
li x9, 2415919045
amominu.w.aq x18, x19, (x9)
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 8(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
sraiw x15, x19, 11
fcvt.s.wu f13, x20, rup
csrrs x16, fflags, x0
fsgnjn.d f15, f17, f17
csrrs x18, fflags, x0
fmul.s f18, f18, f18, rmm
csrrs x14, fflags, x0
fminm.d f17, f15, f14
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f18, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f13, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x15, rtz
csrrs x20, fflags, x0
fli.d f20, 0x1.0p-7
csrrs x20, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x16, x17, x15
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.aq x18, x15, (x12)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binv x14, x14, x20
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fltq.s x15, f14, f15
csrrs x20, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
cpop x14, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f19, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fnmadd.s f18, f15, f14, f14, rne
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnjn.s f16, f17, f15
csrrs x18, fflags, x0
fli.s f15, nan
csrrs x14, fflags, x0
cpopw x19, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f18, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x16, x15, (x8)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x13, 24
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x19, -24
fmin.d f16, f19, f19
csrrs x14, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x19, 0(sp)
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x20, x16
fmul.d f20, f14, f14, rdn
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f14, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence irw, io
li x15, 1 # SDModel boundary_value: integer boundary operand
mulhu x17, x15, x17
fence r, w
li x10, 2415919059
amomin.d.rl x20, x13, (x10)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x20, x17, (x8)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x19, x18, (x12)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x19
csrrs x16, fflags, x0
li x9, 2415919047
fld f13, 0(x9)
csrrs x16, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x20, x13, (x8)
fmaxm.s f19, f18, f17
csrrs x13, fflags, x0
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 9(x11)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x18, x13
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x16, x19
li x17, 0 # SDModel boundary_value: integer boundary operand
slt x19, x17, x16
fli.s f20, 0x1.0p-16
csrrs x13, fflags, x0
sltiu x13, x16, 640
fminm.d f15, f17, f14
csrrs x14, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x20, dyn
csrrs x16, fflags, x0
li x10, 2415919036
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x17, x14, (x10)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f16, f17, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x14, x13, x20
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x16, x14
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x14, x14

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