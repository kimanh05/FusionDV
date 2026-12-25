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
li x13, 0xed61e3b4e8462e8
li x14, 0x9a1a1d0f93a6d516
li x15, 0xca580de3960a22d6
li x16, 0xcd1baec92dfd2c0b
li x17, 0x518548e8f97781e9
li x18, 0x53f456342856a05e
li x19, 0x90d8607017b05438
li x20, 0xf93bbc92315b0250
li x8, 0x102d36703ffe8b6b
fmv.d.x f13, x8
li x8, 0xcaa5ad75a53c567e
fmv.d.x f14, x8
li x8, 0x805ca7f74a30f297
fmv.d.x f15, x8
li x8, 0x8e2056b12b262dc0
fmv.d.x f16, x8
li x8, 0x2317fddaa64eaaa2
fmv.d.x f17, x8
li x8, 0xe832ee195cc85a66
fmv.d.x f18, x8
li x8, 0x87048751d4c1b228
fmv.d.x f19, x8
li x8, 0x2906e9f93d362fa
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x89afd264e05f1e13
sd x10, 0(x9)
li x10, 0x9dbf0459cd7820f2
sd x10, 8(x9)
li x10, 0x35e14a3ec653e91b
sd x10, 16(x9)
li x10, 0xfcd09c73136937ff
sd x10, 24(x9)
li x10, 0xb35fb9f77a6bd6d2
sd x10, 32(x9)
li x10, 0xedbaafeb0a68165f
sd x10, 40(x9)
li x10, 0xac82ff5b019b92d6
sd x10, 48(x9)
li x10, 0xd8645b333730a4e1
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fle.s x18, f18, f20
csrrs x20, fflags, x0
slti x16, x14, -1397
sh3add x17, x17, x18
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 8(x11)
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x18, dyn
csrrs x18, fflags, x0
fminm.s f14, f15, f17
csrrs x20, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x19, 33
fminm.s f19, f20, f17
csrrs x17, fflags, x0
fle.s x20, f14, f19
csrrs x16, fflags, x0
c.addi x15, -1
li x20, 1 # SDModel boundary_value: integer boundary operand
ctz x17, x20
sll x16, x15, x19
fclass.s x18, f18
csrrs x20, fflags, x0
li x12, 2415919036
ld x18, 15(x12)
c.and x15, x14
divu x14, x17, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f19, f15, f20, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrsi x20, cycle, 15
fcvt.lu.s x13, f17, rtz
csrrs x16, fflags, x0
sh1add.uw x18, x13, x15
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x18, x16, x16
mul x19, x14, x18
fmul.d f15, f14, f14, rne
csrrs x15, fflags, x0
li x10, 2415919064
amoswap.d.aqrl x17, x19, (x10)
subw x16, x15, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f14, f19, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
slt x16, x16, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
ctz x15, x13
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 0(x12)
li x12, 2415919038
amomax.w.aq x14, x14, (x12)
fminm.s f14, f13, f19
csrrs x20, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x18, x15, (x11)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.aq x20, x15, (x12)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x17, x19, x15
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x14, x14, x19
bext x15, x13, x14
fmax.s f18, f17, f18
csrrs x18, fflags, x0
clzw x20, x16
sh3add.uw x20, x18, x14
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x13, x13
lui x15, 839680
li x10, 2415919065
ld x20, 14(x10)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x13, 8(sp)
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fcvt.wu.s x13, f14, rdn
csrrs x16, fflags, x0
fcvt.s.lu f15, x16, dyn
csrrs x15, fflags, x0
c.subw x14, x13
fleq.d x20, f17, f16
csrrs x19, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f14, f15, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
flt.d x19, f14, f20
csrrs x13, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.slli x13, 9
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 429594332 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4279529146 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f20, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f17, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
addi x13, x16, 976
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4895202958685206704 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2469700595304735724 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f20, f17, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919043
lh x19, 5(x12)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x17, x17, (x8)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
c.ebreak
li x11, 2415919035
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x17, x15, (x11)
mulh x14, x15, x17
li x14, -1 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
fle.s x13, f17, f17
csrrs x13, fflags, x0
li x8, 2415919058
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x20, x17, (x8)
fltq.s x20, f14, f16
csrrs x18, fflags, x0
fence.i
c.or x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f18, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x14, x20, 1077
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fmax.d f13, f20, f13
csrrs x20, fflags, x0
li x9, 2415919043
sw x13, 11(x9)
max x18, x18, x17
li x19, 1 # SDModel boundary_value: integer boundary operand
sraiw x16, x19, 15
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x16, x18
fltq.d x15, f19, f18
csrrs x19, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
mulhu x14, x17, x16
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x18, 7(x12)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x20, x13, (x12)
addi x13, x18, -1552
xor x17, x16, x15
remu x14, x18, x20
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 16(x12)
fmv.d.x f18, x15
csrrs x13, fflags, x0
fmadd.s f14, f18, f16, f16, rup
csrrs x18, fflags, x0
fminm.d f17, f17, f15
csrrs x15, fflags, x0
fmax.d f15, f13, f15
csrrs x15, fflags, x0
xor x20, x13, x20
fcvt.lu.d x15, f18, dyn
csrrs x18, fflags, x0
fle.d x18, f13, f14
csrrs x14, fflags, x0
li x9, 2415919037
flw f18, 3(x9)
csrrs x18, fflags, x0
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x17, x13, x17
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 4(x11)
lui x15, 118784
slt x14, x13, x13
divu x20, x15, x13
li x10, 2415919053
ld x17, 3(x10)
fnmsub.d f18, f14, f17, f17, dyn
csrrs x16, fflags, x0
lui x17, 786432
subw x20, x18, x19
li x19, -1 # SDModel boundary_value: integer boundary operand
maxu x14, x19, x17
fence ir, w
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f15, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsub.s f15, f15, f15, rmm
csrrs x19, fflags, x0
bclri x20, x15, 3
li x2, 2415919042
c.lwsp x19, 8(sp)
li x10, 2415919055
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x18, x16, (x10)
li x12, 2415919069
li x17, 0 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x17, x15, (x12)
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 1(x11)
csrrs x18, fflags, x0
fence.tso
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f20, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsub.d f20, f14, f15, dyn
csrrs x13, fflags, x0
csrrci x20, dscratch0, 31
bseti x19, x18, 44
flt.s x17, f16, f17
csrrs x19, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sh3add x15, x20, x13
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x20, x13, x18
fround.s f15, f20, rtz
csrrs x18, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sh3add x15, x19, x16
slli.uw x19, x18, 59
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x17
csrrs x19, fflags, x0
fcvt.d.l f19, x19, rmm
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sltiu x15, x15, -195
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x18, x19
mulh x19, x13, x13
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x14, x18
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x15, x14, 12
fsgnjx.s f18, f18, f20
csrrs x13, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 8(x8)
srai x15, x19, 14
fsgnjn.d f17, f13, f15
csrrs x17, fflags, x0
fence.i
li x10, 2415919069
c.ld x14, 0(x10)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x13, x15, (x9)
li x11, 2415919051
c.sw x14, 8(x11)
fle.d x20, f20, f17
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x13, x13, x19
li x20, 7747012156200487716
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x18, mtval, x20
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x14, x20
or x20, x20, x14
divu x18, x16, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f17, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
xori x17, x20, -1209
li x14, 1 # SDModel boundary_value: integer boundary operand
clzw x13, x14
fnmadd.s f14, f17, f14, f19, rmm
csrrs x13, fflags, x0
c.add x20, x17
li x14, 1 # SDModel boundary_value: integer boundary operand
addi x16, x14, -1245
fence.i
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x15, x16
fence ow, rw
fmul.s f15, f19, f16, dyn
csrrs x16, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
zext.h x19, x18
li x16, 0 # SDModel boundary_value: integer boundary operand
max x17, x16, x20
fmax.d f16, f20, f20
csrrs x16, fflags, x0
li x11, 2415919041
amomaxu.d.aq x20, x16, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f13, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.l f20, x20, rdn
csrrs x17, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x16, x13, 10
li x8, 2415919045
amomaxu.d.aq x17, x20, (x8)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.aq x17, x16, (x9)
fli.d f18, 1.0
csrrs x20, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x15, x19
fmax.d f18, f15, f13
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f13, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x17, x13, (x9)
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 14(x11)
fleq.s x15, f14, f15
csrrs x14, fflags, x0
li x11, 2415919032
amoand.d x13, x15, (x11)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x20, x20, 28
li x10, 2415919068
amoadd.w.rl x14, x19, (x10)
fltq.s x13, f20, f18
csrrs x19, fflags, x0
fleq.d x15, f16, f16
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f20, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.srai x14, 1
c.subw x15, x13
froundnx.s f13, f16, dyn
csrrs x13, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x13, x20, 878
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x14, x20, x18
li x12, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 13(x12)
li x10, 2415919072
amomax.d.aq x16, x16, (x10)
fmaxm.s f13, f20, f16
csrrs x19, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
clz x17, x16
fence.i
fltq.d x16, f20, f16
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f16, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919036
fsw f16, 14(x8)
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f19, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.tso
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x14, 15(x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f13, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x14, x20, 29
fcvt.d.lu f13, x19, rup
csrrs x16, fflags, x0
li x12, 2415919046
amomin.w x20, x16, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x20, x15, 16
fsgnjn.d f18, f14, f19
csrrs x16, fflags, x0
fcvt.s.lu f16, x20, rtz
csrrs x14, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 0(x12)
fminm.d f17, f20, f19
csrrs x15, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x17, dyn
csrrs x19, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x13, x18
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x15, x14, 12
fence.tso
li x8, 2415919066
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x15, x17, (x8)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x14, x19, (x8)
li x11, 2415919054
amoand.d x18, x16, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x15, x20
fcvt.l.d x13, f18, dyn
csrrs x19, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
slti x17, x16, 1538
divuw x18, x13, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f19, f14, f20, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f17, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x14, x13
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 16(x8)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x20, x16, x15
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d x19, x16, (x10)
li x2, 2415919071
c.swsp x18, 8(sp)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x15, x19, 50
li x9, 2415919064
fsd f20, 13(x9)
csrrs x19, fflags, x0
fence.i
li x16, 29
li x16, 0 # SDModel boundary_value: integer boundary operand
csrrc x13, fcsr, x16
li x13, 1 # SDModel boundary_value: integer boundary operand
sltiu x17, x13, -1041
sh3add x18, x16, x18
fence.i
c.srai x14, 36
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f19, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmsub.d f16, f13, f17, f17, rup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f14, f19, f18, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x14, x15, (x8)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x15
csrrs x14, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x20, x17, (x12)
fcvt.d.s f16, f14
csrrs x17, fflags, x0
srlw x13, x17, x19
remu x15, x16, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2152841803259368688 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4480385414062522027 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f14, f20, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnjx.s f13, f20, f16
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f20, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x10, 2415919046
amoand.d.aqrl x17, x14, (x10)
feq.d x14, f18, f17
csrrs x16, fflags, x0
feq.d x14, f19, f20
csrrs x13, fflags, x0
fleq.d x16, f14, f13
csrrs x15, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x15, 20
lui x14, 667648
li x19, -1 # SDModel boundary_value: integer boundary operand
zext.h x13, x19
csrrsi x15, mtval, 30
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x16, x18, x19
li x13, -1 # SDModel boundary_value: integer boundary operand
sext.h x13, x13
li x2, 2415919050
c.lwsp x15, 16(sp)
fence.i
li x9, 2415919036
lhu x14, 8(x9)
li x18, 1 # SDModel boundary_value: integer boundary operand
ctzw x19, x18
ctz x17, x20
fcvt.wu.d x18, f16, dyn
csrrs x20, fflags, x0
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 12(x11)
li x10, 2415919066
lw x19, 6(x10)
fltq.d x18, f14, f17
csrrs x19, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x15, x20, x17
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x17, x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f15, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x13, 1 # SDModel boundary_value: integer boundary operand
ori x19, x13, 1250
fcvt.l.s x15, f14, rup
csrrs x17, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
slli.uw x15, x18, 39
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x20, 8(sp)
li x16, -1 # SDModel boundary_value: integer boundary operand
sraw x20, x16, x17
fnmsub.d f15, f19, f19, f18, dyn
csrrs x13, fflags, x0
bclr x20, x17, x20
min x20, x19, x14
remw x13, x17, x16
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 12(sp)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x16, x14, (x12)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x20, x17, x15
divuw x20, x16, x14
li x10, 2415919069
amoor.d.rl x17, x13, (x10)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x15, x17
mul x20, x17, x17
li x11, 2415919072
li x19, -1 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x19, x16, (x11)
fence.tso
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f19, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.addw x13, x15
fsgnj.s f17, f13, f16
csrrs x15, fflags, x0
mul x19, x20, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f17, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x14, rdn
csrrs x16, fflags, x0
fence irw, iow
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x15, 21
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x15, x14, 33
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x17, x13, (x10)
csrrwi x16, mtval2, 20
li x8, 2415919060
c.sd x13, 0(x8)
clz x20, x16
fsgnjx.d f20, f16, f16
csrrs x13, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x20
csrrs x13, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
bclri x19, x17, 6
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f15, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.s.l f16, x13, rne
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
bexti x14, x14, 43
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f19, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.s.l f17, x16, dyn
csrrs x18, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctzw x20, x18
ctz x14, x18
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
sra x18, x18, x20
froundnx.s f17, f20, dyn
csrrs x20, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x19, x15, (x12)
slliw x17, x14, 5
fdiv.d f19, f17, f13, dyn
csrrs x18, fflags, x0
fli.d f14, 0x1.0p-16
csrrs x15, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f13, f17, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x18, 9(x10)
li x11, 2415919062
sb x20, 3(x11)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x17, x18, 56
cpop x16, x14
mul x17, x15, x16
fnmadd.d f18, f20, f20, f19, dyn
csrrs x16, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
or x20, x17, x19
sra x20, x14, x13
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x13, 6
mulhsu x19, x18, x13
fmul.d f19, f15, f13, rdn
csrrs x15, fflags, x0
fcvt.s.lu f20, x20, dyn
csrrs x19, fflags, x0
clzw x20, x18
fdiv.s f20, f20, f20, rup
csrrs x13, fflags, x0
fsub.s f16, f13, f17, rmm
csrrs x13, fflags, x0
fadd.d f16, f15, f20, rne
csrrs x13, fflags, x0
c.andi x13, 9
li x8, 2415919042
amoadd.d.rl x15, x13, (x8)
ctzw x15, x15
fence.i
fcvt.s.d f16, f15, dyn
csrrs x20, fflags, x0
li x9, 2415919065
amominu.d.aq x13, x18, (x9)
fsgnj.d f14, f19, f20
csrrs x18, fflags, x0
li x12, 2415919052
sh x15, 15(x12)
bclr x18, x19, x17
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x17, 24
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 10(x10)
csrrs x16, fflags, x0
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x16, 9(x10)
divu x17, x18, x13
min x20, x20, x20
fence.i
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 15(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f17, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
slliw x16, x15, 22
slliw x14, x15, 21
minu x19, x15, x19
ctz x16, x16
fmadd.d f19, f15, f16, f16, rup
csrrs x16, fflags, x0
addiw x14, x18, -1713
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x18, x19
fcvt.d.l f13, x18, dyn
csrrs x20, fflags, x0
fsgnjn.d f17, f18, f18
csrrs x17, fflags, x0
li x11, 2415919062
sh x20, 9(x11)
addi x15, x19, -789
li x12, 2415919032
amominu.d.aq x19, x16, (x12)
c.li x15, 3
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x16, x18
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x20, x18, (x9)
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x17
csrrs x13, fflags, x0
sltiu x20, x15, -1796
mulh x19, x19, x13
divu x17, x13, x20
fli.s f17, 1.25
csrrs x20, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
srliw x15, x19, 9
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x14, x13
min x15, x14, x20
c.subw x14, x15
remuw x18, x18, x19
flt.s x15, f19, f16
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x13, x14
li x11, 2415919056
sh x15, 4(x11)
fminm.s f14, f15, f16
csrrs x16, fflags, x0
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 5(x9)
csrrs x15, fflags, x0
c.li x13, 15
srli x14, x14, 30
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 9(x10)
csrrs x16, fflags, x0
flt.d x17, f20, f19
csrrs x13, fflags, x0
li x10, 2415919069
amoor.w.aq x15, x13, (x10)
divuw x16, x16, x15
fnmsub.s f14, f16, f18, f18, dyn
csrrs x18, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x19
csrrs x15, fflags, x0
sraiw x17, x19, 24
addw x17, x19, x18
li x13, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x13
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f20, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
lui x17, 57344
fleq.d x14, f15, f20
csrrs x19, fflags, x0
fle.s x15, f17, f15
csrrs x19, fflags, x0
mul x20, x17, x20
fcvt.w.d x19, f13, rdn
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.and x14, x13
fadd.s f19, f16, f18, rtz
csrrs x20, fflags, x0
fsgnjx.s f15, f14, f13
csrrs x19, fflags, x0
fmv.x.w x13, f13
csrrs x15, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x13, x20, (x10)
c.ebreak
li x8, 2415919062
lwu x19, 4(x8)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x16, x17, (x10)
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x18, x19
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srl x17, x19, x16
li x17, -1 # SDModel boundary_value: integer boundary operand
sllw x17, x17, x19
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w x17, x20, (x9)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f15, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
bset x14, x17, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x15, x14
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x13, x14, -846
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
slli x13, x14, 8
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x18, x20, x17
andi x15, x13, 1481
fli.s f18, 1.5
csrrs x15, fflags, x0
csrrci x14, mcause, 1
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.ebreak
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x13, dyn
csrrs x14, fflags, x0
fcvt.s.w f17, x15, dyn
csrrs x20, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.add x20, x13
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x15, x16, (x10)
fence.i
fcvt.wu.s x15, f19, dyn
csrrs x13, fflags, x0
fmax.d f18, f16, f15
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
binv x18, x13, x16
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 8(x11)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x15, x13, (x9)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x18, x18, (x9)
addi x15, x20, 1383
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3374355918 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3834309468 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f13, f18, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.d.s f17, f15
csrrs x17, fflags, x0
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 11(x9)
csrrs x17, fflags, x0
li x10, 2415919034
lw x18, 12(x10)
addiw x18, x17, 762
fli.s f19, 1.25
csrrs x19, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 16(x11)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
xor x14, x14, x17
fleq.s x19, f14, f20
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x13, x16, x13
fsgnjx.s f16, f13, f13
csrrs x17, fflags, x0
sext.b x20, x16
srli x16, x16, 42
c.li x17, 26
fmaxm.s f15, f16, f19
csrrs x16, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
ctzw x16, x14
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x14, x14, 22
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f15, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f15, f13, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnjn.d f17, f13, f13
csrrs x18, fflags, x0
subw x20, x13, x17
fmaxm.d f18, f20, f17
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f18, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919043
lhu x20, 15(x8)
srliw x18, x16, 6
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 2(x10)
csrrs x14, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
xor x17, x18, x14
c.lui x20, 0xa
fminm.d f13, f17, f19
csrrs x15, fflags, x0
rem x14, x18, x17
fleq.s x14, f17, f19
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x20, x15, x19
c.addi x19, 15
li x8, 2415919061
lb x18, 4(x8)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x17, 60
addiw x19, x20, -1520
c.addi x13, 8
fcvt.d.s f13, f14
csrrs x13, fflags, x0
div x20, x15, x16
fmsub.s f19, f20, f18, f20, rup
csrrs x18, fflags, x0
fmin.d f14, f20, f17
csrrs x13, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f13, f16, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
sllw x17, x19, x17
feq.d x16, f16, f16
csrrs x15, fflags, x0
c.add x19, x14
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x17, x17, (x12)
fmul.s f20, f14, f16, rmm
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919051
amomin.d.aq x20, x13, (x12)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srl x14, x19, x14
fence.tso
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x17, x15, x19
mulhsu x14, x14, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f20, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
xori x16, x14, 1577
c.addi x17, -27
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x13, x16
li x17, 0 # SDModel boundary_value: integer boundary operand
sraw x18, x17, x15
fsub.s f20, f18, f20, rup
csrrs x20, fflags, x0
li x11, 2415919042
amominu.w.aq x20, x15, (x11)
fli.d f18, 0.4375
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f17, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x18, x19, x16
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x15, x17
li x10, 2415919063
lwu x17, 6(x10)
fcvt.d.lu f18, x20, rne
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
lui x14, 532480
c.mv x18, x17
sll x18, x14, x14
binv x15, x19, x19
li x2, 2415919062
c.sdsp x19, 16(sp)
sltiu x20, x19, 1685
li x18, -1 # SDModel boundary_value: integer boundary operand
sltu x17, x18, x19
fence.i
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x16, x20, x18
fadd.s f18, f17, f19, dyn
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
c.addw x14, x14
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x17, x13, 1637
mulhsu x20, x20, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f14, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919072
amoand.d.rl x20, x13, (x10)
sext.b x18, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f14, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
add x13, x16, x19
fround.s f13, f14, dyn
csrrs x15, fflags, x0
li x9, 2415919052
amoor.w.aq x13, x17, (x9)
or x17, x19, x17
fmv.d.x f18, x18
csrrs x14, fflags, x0
clzw x19, x20
xori x14, x15, -1815
fcvt.s.w f18, x20, rup
csrrs x13, fflags, x0
sh2add.uw x18, x19, x13
sll x18, x17, x18
or x14, x19, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x14, dyn
csrrs x19, fflags, x0
fmv.w.x f20, x13
csrrs x13, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x18, x15, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f13, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x16, 1
fmaxm.d f18, f17, f16
csrrs x17, fflags, x0
fence.i
fence.i
bexti x16, x17, 30
li x2, 2415919034
c.sdsp x20, 16(sp)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x16, x18, (x11)
li x12, 2415919049
sw x14, 0(x12)
c.mv x14, x16
fmax.s f14, f19, f19
csrrs x19, fflags, x0
c.xor x14, x14
li x2, 2415919067
c.swsp x20, 4(sp)
fmul.d f18, f20, f20, dyn
csrrs x15, fflags, x0
c.li x15, 21
fle.s x19, f18, f17
csrrs x14, fflags, x0
rem x13, x17, x13
bseti x13, x13, 9
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
bset x16, x13, x17
li x11, 2415919056
c.ld x14, 0(x11)
fcvt.s.l f20, x20, rmm
csrrs x17, fflags, x0
c.nop
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrsi x15, mtval2, 9
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x19, dyn
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
mulw x17, x15, x16
c.li x13, 27
fsgnj.d f17, f18, f17
csrrs x14, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 4(sp)
fcvt.l.d x20, f15, rup
csrrs x18, fflags, x0
fence.i
fcvt.d.l f16, x16, dyn
csrrs x19, fflags, x0
fcvt.s.wu f18, x18, dyn
csrrs x16, fflags, x0
flt.s x18, f15, f20
csrrs x19, fflags, x0
bset x19, x16, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f19, f13, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmax.d f16, f17, f19
csrrs x18, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x18, 16(x11)
cpop x13, x17
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 16(sp)
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x17, 5(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
minu x20, x14, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f15, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f13, f20, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f13, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919035
ld x19, 12(x9)
remu x17, x19, x14
fsgnjn.s f17, f17, f19
csrrs x14, fflags, x0
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 12(x9)
bext x20, x20, x16
c.xor x15, x15
li x12, 2415919053
sd x16, 1(x12)
fnmadd.d f13, f17, f19, f18, rne
csrrs x15, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
xor x17, x19, x20
ctzw x14, x17
li x9, 2415919055
sw x17, 14(x9)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f19, f14, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fle.d x15, f17, f17
csrrs x15, fflags, x0
li x12, 2415919065
amoxor.d.rl x16, x18, (x12)
li x18, -1 # SDModel boundary_value: integer boundary operand
zext.h x19, x18
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x18, x13, (x9)
c.addiw x17, 0
li x17, -1 # SDModel boundary_value: integer boundary operand
c.slli x17, 22
li x8, 2415919048
amoxor.d.rl x13, x14, (x8)
li x16, 1 # SDModel boundary_value: integer boundary operand
sh1add x16, x16, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f19, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.d.wu f15, x20
csrrs x20, fflags, x0
c.and x14, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -777998707394996860 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f17, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fltq.s x20, f13, f15
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 0(x11)
csrrs x17, fflags, x0
c.addw x14, x14
fmsub.s f20, f16, f13, f17, rne
csrrs x16, fflags, x0
c.and x15, x14
c.slli x14, 59
li x9, 2415919036
amoadd.w.rl x14, x14, (x9)
flt.d x16, f18, f14
csrrs x19, fflags, x0
srl x17, x17, x19
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x14, x14
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
and x17, x19, x13
binv x20, x17, x19
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x18, x16, x19
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x20, x13, x18
fence.i
rem x14, x19, x19
sltiu x17, x20, -444
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x18, x15, x19
li x10, 2415919057
amominu.d.aqrl x19, x14, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f20, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x20, rup
csrrs x19, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x19, x15
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x13, x15, x14
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x20, 15(x11)
slti x17, x20, -898
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x14, x19, x15
fmv.x.w x16, f15
csrrs x19, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x8)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x15, x20
fmaxm.d f16, f20, f20
csrrs x17, fflags, x0
lui x19, 585728
fli.d f17, 0.375
csrrs x20, fflags, x0
li x10, 2415919044
amoor.w.rl x18, x19, (x10)
binvi x14, x13, 54
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x17, dyn
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.srai x15, 15
orc.b x13, x13
fmaxm.s f15, f15, f14
csrrs x18, fflags, x0
fminm.d f18, f20, f15
csrrs x19, fflags, x0
fcvt.s.w f18, x14, dyn
csrrs x20, fflags, x0
mulhsu x20, x16, x18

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