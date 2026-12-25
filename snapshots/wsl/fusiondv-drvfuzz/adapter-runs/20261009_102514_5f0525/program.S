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
li x13, 0xcfac4f55f7a2bc07
li x14, 0x625758cd7723ab0c
li x15, 0xde0f073dc6902e8b
li x16, 0xc1916179380f4416
li x17, 0xbffbe34155b81545
li x18, 0xdec14196d2a38c65
li x19, 0xd5b8cf55058a74b9
li x20, 0xa4a27e225410599e
li x8, 0x6d29f69013af28cf
fmv.d.x f13, x8
li x8, 0x89bce66079d83450
fmv.d.x f14, x8
li x8, 0x99a1838f9a5dee0e
fmv.d.x f15, x8
li x8, 0xc8badf881bfabb90
fmv.d.x f16, x8
li x8, 0x991dce331627e711
fmv.d.x f17, x8
li x8, 0x8a38bf9ede151de0
fmv.d.x f18, x8
li x8, 0xaea903680a4d863
fmv.d.x f19, x8
li x8, 0x6d57a8b98ef3aec4
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd20af0ecf18194fd
sd x10, 0(x9)
li x10, 0xe03a5904d8c1d49d
sd x10, 8(x9)
li x10, 0x6759a4a9540757ba
sd x10, 16(x9)
li x10, 0x6d0336ea683529ef
sd x10, 24(x9)
li x10, 0xb8264c7c2ee5c625
sd x10, 32(x9)
li x10, 0x46d5c217e9b42e86
sd x10, 40(x9)
li x10, 0xf91685d23acabcdd
sd x10, 48(x9)
li x10, 0xa668df1fdd71eb74
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
sltu x15, x15, x17
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x18, rne
csrrs x20, fflags, x0
remu x17, x15, x18
cpop x16, x18
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x13, x20, (x11)
li x11, 2415919066
ld x13, 10(x11)
fence.i
fadd.s f17, f17, f19, rne
csrrs x13, fflags, x0
li x9, 2415919072
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x20, x17, (x9)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
slt x17, x15, x13
xori x15, x20, -446
fdiv.d f20, f19, f17, rtz
csrrs x19, fflags, x0
fmul.d f13, f18, f18, rdn
csrrs x13, fflags, x0
li x16, -1667701017009071638
csrrw x16, cycle, x16
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x19, x13
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x14, x19
fadd.d f18, f16, f19, rup
csrrs x18, fflags, x0
fmv.w.x f18, x19
csrrs x17, fflags, x0
div x14, x13, x20
li x14, -1 # SDModel boundary_value: integer boundary operand
sh3add x18, x14, x20
fmul.d f13, f20, f13, dyn
csrrs x15, fflags, x0
fadd.s f18, f18, f18, rdn
csrrs x15, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 16(x9)
sh3add.uw x19, x19, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fdiv.d f19, f15, f17, rdn
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f17, f15, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919032
amoor.d.rl x14, x14, (x10)
fsub.s f18, f20, f18, rdn
csrrs x18, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
mulhsu x20, x16, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f20, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmadd.s f15, f15, f19, f19, rmm
csrrs x18, fflags, x0
srl x19, x14, x18
bexti x18, x15, 15
li x12, 2415919042
li x13, -1 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x13, x17, (x12)
li x20, 1 # SDModel boundary_value: integer boundary operand
min x20, x20, x20
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
clz x13, x13
fence.i
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f17, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fli.s f14, 0.375
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f14, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x13, x19
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x18, x15
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x19, x19, x15
li x16, 1 # SDModel boundary_value: integer boundary operand
minu x18, x16, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f16, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srai x15, 49
c.addiw x14, 9
li x11, 2415919035
li x15, 0 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x15, x19, (x11)
bseti x16, x15, 9
csrrsi x17, time, 30
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x16, x13, x14
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x17, x14, -1378
fmaxm.d f15, f14, f16
csrrs x18, fflags, x0
c.lui x15, 0x16
fcvt.d.s f18, f20
csrrs x17, fflags, x0
li x10, 2415919036
flw f16, 16(x10)
csrrs x17, fflags, x0
srlw x19, x15, x16
fmv.x.w x14, f15
csrrs x20, fflags, x0
li x2, 2415919033
c.lwsp x17, 4(sp)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sra x19, x14, x18
fence.i
li x2, 2415919039
c.sdsp x19, 0(sp)
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 5(x9)
sext.b x13, x17
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x14, x17
fcvt.d.wu f13, x13
csrrs x20, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
max x18, x17, x19
rem x14, x19, x16
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x16, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f17, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919067
amoor.d.aq x17, x19, (x8)
mulhsu x19, x19, x16
sext.h x20, x19
fence.i
li x14, 9
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x16, mcause, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f13, f15, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f20, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
slli x14, x15, 21
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
subw x19, x19, x15
bclri x13, x19, 63
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f19, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
sext.h x15, x16
fence ior, ir
fleq.s x19, f13, f20
csrrs x16, fflags, x0
fround.d f19, f16, rup
csrrs x13, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f15, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919043
fsd f15, 13(x9)
csrrs x17, fflags, x0
fence.i
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 4(x11)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x20, x15, x15
fcvt.d.s f15, f18
csrrs x17, fflags, x0
fminm.d f19, f18, f16
csrrs x15, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
and x13, x16, x13
li x9, 2415919048
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x20, x15, (x9)
fmadd.d f19, f20, f19, f13, dyn
csrrs x17, fflags, x0
li x11, 2415919046
li x16, -1 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x16, x13, (x11)
fcvt.s.wu f16, x20, rmm
csrrs x16, fflags, x0
bset x18, x20, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f14, f13, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x16, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f15, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x13, x20
li x2, 2415919060
c.ldsp x15, 0(sp)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
binv x20, x19, x15
fcvt.d.wu f20, x14
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x18, x13, x14
c.add x19, x19
bseti x19, x13, 18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f13, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.lu.d x14, f18, rup
csrrs x19, fflags, x0
sraw x20, x15, x14
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x19, x16, 23
fli.d f16, 0.875
csrrs x13, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sh3add x19, x16, x18
fence.i
li x9, 2415919069
lb x20, 5(x9)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x13, x15
fdiv.d f13, f16, f20, rtz
csrrs x13, fflags, x0
slti x20, x20, -831
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x20, rtz
csrrs x13, fflags, x0
fcvt.d.w f18, x20
csrrs x20, fflags, x0
clz x19, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f14, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x18, x15, 6
xori x16, x20, 654
li x12, 2415919067
amomax.w.rl x17, x15, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f13, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
feq.s x20, f18, f14
csrrs x18, fflags, x0
add x13, x15, x16
fmadd.s f17, f19, f16, f18, rdn
csrrs x19, fflags, x0
li x9, 2415919070
amominu.d x15, x19, (x9)
fcvt.d.lu f20, x20, dyn
csrrs x16, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x16, x13, (x12)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x19, x16, x14
divuw x15, x14, x17
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 3(x9)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x16, x14, x13
fcvt.wu.d x14, f14, rne
csrrs x19, fflags, x0
fmax.s f14, f15, f20
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x13, x18, (x11)
li x9, 2415919038
sb x18, 0(x9)
fence.i
li x2, 2415919072
c.sdsp x19, 0(sp)
c.xor x14, x13
li x12, 2415919071
amoswap.d.rl x18, x16, (x12)
fminm.s f16, f14, f19
csrrs x14, fflags, x0
c.sub x15, x13
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x16, dyn
csrrs x17, fflags, x0
and x19, x15, x13
cpopw x18, x15
fmadd.s f20, f15, f13, f18, rmm
csrrs x15, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x14, 4
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
bexti x13, x16, 49
slti x18, x17, -1935
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f15, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.xor x13, x14
flt.s x13, f13, f15
csrrs x19, fflags, x0
li x9, 2415919063
fsw f18, 5(x9)
csrrs x20, fflags, x0
srai x13, x15, 6
bext x19, x16, x14
fcvt.d.l f17, x20, rdn
csrrs x15, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f16, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsgnj.d f15, f13, f20
csrrs x19, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x14, x18, x14
li x9, 2415919053
amoand.w.rl x13, x17, (x9)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x19
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.or x15, x14
fclass.s x20, f15
csrrs x13, fflags, x0
fence.i
fcvt.lu.s x14, f19, rtz
csrrs x20, fflags, x0
li x9, 2415919055
ld x17, 8(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x15, x18, 58
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpopw x13, x16
maxu x16, x15, x17
c.xor x13, x13
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x15, x17, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f14, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fnmsub.d f19, f15, f13, f17, rmm
csrrs x19, fflags, x0
csrrsi x16, fflags, 30
divu x13, x16, x16
li x2, 2415919035
c.swsp x14, 8(sp)
srl x20, x19, x14
maxu x13, x19, x13
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x14, x15, (x10)
c.sub x15, x13
c.or x14, x15
c.addiw x13, -2
sh3add x16, x19, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f19, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f15, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
maxu x19, x19, x20
feq.s x14, f17, f17
csrrs x13, fflags, x0
fence.i
li x10, 2415919052
c.lw x13, 0(x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f19, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
sraw x19, x14, x13
remuw x19, x15, x19
bseti x16, x18, 47
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 12(x9)
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f15, 6(x11)
csrrs x17, fflags, x0
c.or x15, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f17, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f16, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -1783298017406521462 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f15, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
add.uw x19, x14, x17
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x17, 14(x8)
li x18, 1 # SDModel boundary_value: integer boundary operand
sltu x14, x18, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f13, f16, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
remuw x20, x19, x17
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f17, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
fltq.d x16, f18, f13
csrrs x14, fflags, x0
fcvt.l.s x17, f13, rne
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
froundnx.d f17, f18, dyn
csrrs x18, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f18, f16, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
sh3add x20, x15, x16
li x9, 2415919063
amoxor.w.rl x19, x20, (x9)
li x11, 2415919036
amomin.d.aq x20, x19, (x11)
li x20, -1 # SDModel boundary_value: integer boundary operand
bext x17, x20, x20
fcvt.lu.s x16, f20, rtz
csrrs x16, fflags, x0
slli.uw x16, x16, 16
subw x20, x14, x14
fcvt.s.wu f13, x18, rup
csrrs x15, fflags, x0
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 3(x9)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x13, x15, 2
fcvt.d.wu f17, x16
csrrs x19, fflags, x0
li x9, 2415919069
amominu.d.aqrl x19, x20, (x9)
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f18, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
slli x16, x13, 27
fmadd.s f20, f20, f16, f13, dyn
csrrs x14, fflags, x0
sub x20, x16, x15
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x20, x16, x17
li x8, 2415919039
sd x19, 12(x8)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1597812343003311531 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f19, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
sltu x14, x13, x19
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x17, x13, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1234005826006727215 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 6500333489933391435 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f18, f20, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
c.li x13, -9
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f17, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 12(x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f19, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -2381880366491859499 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1008284998926310671 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f17, f14, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.sub x15, x13
c.ebreak
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x14, x15, x13
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x20, dyn
csrrs x13, fflags, x0
c.srli x14, 21
li x20, -1 # SDModel boundary_value: integer boundary operand
addi x14, x20, -1043
binv x14, x14, x16
li x12, 2415919059
amomin.d x18, x20, (x12)
c.addi16sp sp, 16
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
ori x13, x13, -1904
subw x18, x13, x19
li x10, 2415919039
amoor.d.aqrl x17, x18, (x10)
fminm.d f18, f15, f15
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f20, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fdiv.d f13, f20, f13, dyn
csrrs x20, fflags, x0
slt x14, x20, x16
slti x17, x13, -629
li x8, 2415919033
amoxor.d.aq x20, x14, (x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.d.l f19, x20, rtz
csrrs x17, fflags, x0
li x12, 2415919043
lhu x18, 14(x12)
max x20, x15, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
froundnx.s f20, f20, dyn
csrrs x16, fflags, x0
li x12, 2415919069
amomaxu.d x13, x16, (x12)
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x8)
fli.s f17, min
csrrs x18, fflags, x0
sh1add.uw x20, x16, x20
fcvt.s.d f18, f19, rup
csrrs x17, fflags, x0
li x11, 2415919065
amomin.d.rl x15, x14, (x11)
fsgnjx.d f17, f14, f17
csrrs x15, fflags, x0
sh3add x18, x19, x17
fence.i
srlw x20, x20, x13
fence.i
li x11, 2415919032
li x20, 1 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x20, x13, (x11)
li x11, 2415919070
amoswap.d.aq x19, x18, (x11)
li x9, 2415919062
amominu.d.aq x20, x15, (x9)
fmsub.d f18, f20, f20, f13, dyn
csrrs x14, fflags, x0
fnmsub.d f17, f13, f18, f13, rmm
csrrs x18, fflags, x0
minu x18, x19, x19
li x13, -1 # SDModel boundary_value: integer boundary operand
c.add x14, x13
remw x13, x19, x17
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x18, x17, (x12)
rem x16, x14, x18
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x16, x16, (x10)
fmaxm.s f18, f15, f19
csrrs x18, fflags, x0
c.lui x13, 0xc
add x17, x15, x13
fcvt.d.lu f17, x17, dyn
csrrs x14, fflags, x0
fmax.s f18, f13, f14
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srli x13, 13
fcvt.lu.d x20, f14, dyn
csrrs x14, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 12(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
zext.h x15, x16
li x12, 2415919032
amoxor.d.aqrl x19, x16, (x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f18, f15, f20, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x20, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f20, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmv.x.w x18, f18
csrrs x13, fflags, x0
fadd.s f17, f13, f17, dyn
csrrs x14, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x15, x18, (x8)
fcvt.s.lu f20, x19, rdn
csrrs x15, fflags, x0
fcvt.l.s x19, f15, rmm
csrrs x20, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clzw x13, x20
fli.d f14, 2.5
csrrs x17, fflags, x0
fsgnjx.s f19, f14, f14
csrrs x18, fflags, x0
c.li x17, -15
fcvt.s.l f14, x14, dyn
csrrs x16, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x20, rup
csrrs x19, fflags, x0
fsqrt.s f13, f20, dyn
csrrs x20, fflags, x0
fminm.s f17, f17, f20
csrrs x16, fflags, x0
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 15(x8)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x20, x14, 62
feq.d x14, f14, f20
csrrs x15, fflags, x0
c.lui x16, 0x2
li x14, 0 # SDModel boundary_value: integer boundary operand
sext.h x16, x14
fnmadd.d f14, f15, f17, f17, rtz
csrrs x19, fflags, x0
li x8, 2415919036
lh x14, 6(x8)
fnmadd.s f15, f17, f17, f14, dyn
csrrs x14, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
mul x18, x20, x16
bseti x15, x20, 6
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f16, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x18, x13, 11
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x19, x19
feq.d x16, f13, f13
csrrs x17, fflags, x0
li x10, 2415919043
amomax.w x14, x20, (x10)
li x10, 2415919036
sd x13, 11(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x15, 61
sra x17, x16, x17
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
binv x15, x14, x19
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x18, rmm
csrrs x15, fflags, x0
li x11, 2415919038
amoxor.w x17, x14, (x11)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x18, x18, 13
c.addiw x17, -17
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x20, x15
fdiv.d f13, f19, f14, rup
csrrs x17, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x18, x18, x13
li x14, 0 # SDModel boundary_value: integer boundary operand
binvi x15, x14, 59
fcvt.s.wu f14, x16, rdn
csrrs x18, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x17, x16, (x10)
c.li x20, -25
fsqrt.d f15, f20, rup
csrrs x16, fflags, x0
li x2, 2415919072
c.ldsp x13, 8(sp)
li x8, 2415919040
amoadd.w.aqrl x17, x15, (x8)
c.xor x13, x15
fltq.d x14, f14, f18
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
cpopw x14, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
sh2add x18, x13, x14
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x15, x17, 7
divu x18, x18, x20
li x17, -4792728356562665774
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x19, mscratch, x17
slli.uw x14, x18, 10
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x17, x14, (x10)
li x2, 2415919064
c.ldsp x15, 8(sp)
fleq.d x16, f17, f18
csrrs x17, fflags, x0
fcvt.l.d x15, f13, dyn
csrrs x16, fflags, x0
addi x13, x19, -1015
sltiu x18, x18, 252
sh2add x20, x13, x20
fcvt.d.l f15, x19, rdn
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f15, f20, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
bset x20, x15, x16
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x16, x17, x18
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x13, x14, x17
c.ebreak
li x14, 1 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
fsgnj.d f17, f20, f20
csrrs x19, fflags, x0
fence.i
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x19, x17, x18
li x19, 0 # SDModel boundary_value: integer boundary operand
sra x17, x19, x14
fmv.x.d x14, f17
csrrs x16, fflags, x0
li x12, 2415919038
lwu x16, 16(x12)
srlw x20, x15, x19
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 2(x11)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x18, x19, x19
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x17, x16, x13
li x10, 2415919048
sh x20, 16(x10)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x13, x20, (x9)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x14, x17, x18
c.mv x17, x19
li x12, 2415919047
li x19, -1 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x19, x14, (x12)
clz x18, x17
fcvt.d.s f17, f19
csrrs x16, fflags, x0
fcvt.d.s f15, f17
csrrs x16, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
minu x17, x17, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f13, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 0(x11)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sra x16, x13, x16
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x14, x19, (x10)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x19, x18, 20
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x17, x19, x17
sext.h x18, x19
fcvtmod.w.d x17, f16, rtz
csrrs x15, fflags, x0
li x12, 2415919062
sd x13, 12(x12)
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x15, x20, x19
min x13, x15, x20
fmv.w.x f13, x13
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f15, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
mulhu x19, x19, x15
sext.h x13, x20
fence.i
fsgnjx.s f15, f15, f17
csrrs x15, fflags, x0
fence.i
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 3(x11)
csrrs x17, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x16
csrrs x14, fflags, x0
fround.s f14, f19, dyn
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.subw x14, x14
c.andi x15, -3
mulw x13, x13, x20
li x9, 2415919069
flw f14, 0(x9)
csrrs x19, fflags, x0
fcvt.l.s x15, f20, rne
csrrs x13, fflags, x0
fleq.s x19, f18, f17
csrrs x17, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x14, dyn
csrrs x19, fflags, x0
fsgnjx.d f19, f13, f13
csrrs x14, fflags, x0
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x20, 13(x8)
clzw x20, x19
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add x20, x18, x19
fsub.s f15, f15, f16, rmm
csrrs x17, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x18, x16, x17
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x16, dyn
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f15, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f20, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x18, x20, -1085
li x18, -1 # SDModel boundary_value: integer boundary operand
srai x15, x18, 51
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x18, x18
li x12, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x17, 13(x12)
fnmsub.s f15, f16, f18, f16, rne
csrrs x15, fflags, x0
add x18, x13, x16
li x9, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x20, 11(x9)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x19, x14
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x13, x20, -942
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x14, x16, x20
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 15(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f13, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919035
amomax.d.aqrl x17, x17, (x11)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x14, x18
maxu x18, x20, x16
fleq.d x15, f20, f20
csrrs x16, fflags, x0
sext.h x14, x17
sraw x16, x18, x18
slti x15, x13, -1057
li x19, 1 # SDModel boundary_value: integer boundary operand
c.add x13, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 3975522216 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2436057716 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f18, f17, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.s.wu f14, x15, rne
csrrs x14, fflags, x0
li x9, 2415919051
lhu x20, 3(x9)
binvi x20, x19, 42
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x13, x15, x17
rem x15, x14, x13
li x8, 2415919050
fld f16, 3(x8)
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f13, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f19, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
sltu x17, x17, x14
sltu x15, x20, x18
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x20, x15, x13
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x13, x18, x13
subw x14, x15, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
srl x18, x19, x15
binvi x13, x14, 53
fadd.s f18, f13, f16, rmm
csrrs x14, fflags, x0
li x2, 2415919056
c.ldsp x15, 8(sp)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 0(sp)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x18, x16, (x11)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x18, x16, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f13, f19, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmsub.d f16, f14, f14, f20, dyn
csrrs x18, fflags, x0
li x17, 10
csrrs x20, fflags, x17
mulhu x14, x19, x13
xor x19, x17, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f20, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x15, x19, (x9)
li x9, 2415919055
li x13, -1 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x13, x13, (x9)
fnmsub.s f16, f13, f19, f20, dyn
csrrs x18, fflags, x0
fleq.s x16, f15, f16
csrrs x20, fflags, x0
slli.uw x17, x18, 24
or x14, x13, x13
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 8(x12)
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f17, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
subw x19, x16, x14
fround.d f18, f16, dyn
csrrs x16, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x16, x19, x13
fence.i
fdiv.d f20, f14, f14, rtz
csrrs x18, fflags, x0
or x18, x20, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f20, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 11(x8)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x15, x17
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x19, x15, x15
fence iw, rw
c.nop
csrrci x20, dpc, 5
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f15, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.s.d f15, f17, rup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f20, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
sh3add.uw x16, x20, x18
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x13, 62
c.addw x13, x15
srliw x13, x20, 11
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f15, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
orc.b x20, x18
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
bext x14, x19, x20
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sext.h x13, x14
fltq.d x19, f16, f17
csrrs x20, fflags, x0
binv x20, x20, x19
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 12(sp)
li x11, 2415919043
amomin.d.aq x16, x18, (x11)
zext.h x15, x16
fminm.d f14, f18, f14
csrrs x16, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
minu x14, x16, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f20, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
srai x14, x16, 59
li x10, 2415919057
amoor.w.rl x15, x14, (x10)
fmin.d f14, f20, f20
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x16, x15, 42
sll x19, x14, x14
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
min x16, x18, x19
li x12, 2415919055
amoor.d.aqrl x15, x13, (x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
froundnx.s f17, f20, rtz
csrrs x13, fflags, x0
add x15, x19, x16
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.rl x13, x18, (x11)
fround.s f19, f19, rmm
csrrs x20, fflags, x0
fcvt.s.lu f17, x13, dyn
csrrs x18, fflags, x0
fmaxm.d f15, f17, f17
csrrs x19, fflags, x0
fleq.s x13, f19, f20
csrrs x18, fflags, x0
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x20, x16
fmaxm.s f15, f14, f20
csrrs x17, fflags, x0
fcvt.d.wu f17, x16
csrrs x15, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x15, dyn
csrrs x20, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x14, x16
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x16, x16, 12
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919042
sh x19, 8(x11)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x13, -24
fmsub.d f18, f20, f14, f16, dyn
csrrs x15, fflags, x0
fminm.s f17, f15, f15
csrrs x14, fflags, x0
fcvt.d.s f19, f15
csrrs x19, fflags, x0
li x9, 2415919060
sw x17, 11(x9)
fround.d f19, f16, dyn
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f18, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.and x13, x13
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x13, x19, x17
fcvtmod.w.d x13, f13, rtz
csrrs x20, fflags, x0
slti x15, x16, -1073
li x12, 2415919056
amomin.w.rl x20, x19, (x12)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x16, x14, x16
sra x19, x18, x16
fminm.s f17, f14, f16
csrrs x18, fflags, x0
fmaxm.s f14, f17, f14
csrrs x19, fflags, x0
li x9, 2415919046
amoxor.d x16, x19, (x9)
flt.s x16, f16, f16
csrrs x16, fflags, x0
fcvt.l.d x20, f16, dyn
csrrs x20, fflags, x0
mulw x15, x16, x19
fadd.d f20, f20, f13, rne
csrrs x19, fflags, x0
fsgnj.d f16, f15, f15
csrrs x20, fflags, x0
fnmadd.s f19, f14, f13, f13, dyn
csrrs x18, fflags, x0
fcvt.w.s x20, f19, rmm
csrrs x18, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.rl x16, x15, (x10)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x19, rtz
csrrs x19, fflags, x0
fcvt.s.w f15, x20, rup
csrrs x16, fflags, x0
fcvt.s.w f18, x19, rmm
csrrs x16, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 0(x9)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x19, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f15, f20, f17, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
ctzw x16, x20
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x20, x19, (x12)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x10)
li x11, 2415919034
sw x15, 8(x11)
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x20, 7(x8)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f18, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x18, x15, (x12)
c.addi16sp sp, 16
c.addi16sp sp, 16
li x12, 2415919068
amoand.w.aq x13, x20, (x12)
fnmadd.d f19, f15, f15, f18, dyn
csrrs x15, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x13, 23
flt.d x17, f17, f18
csrrs x14, fflags, x0
sltiu x13, x20, 1410
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x19, rtz
csrrs x16, fflags, x0
fcvtmod.w.d x17, f13, rtz
csrrs x17, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binvi x14, x20, 2
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x17, x17
sext.b x18, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f14, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
or x15, x14, x18
sraw x19, x18, x14
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
sllw x20, x13, x15
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x17, x14, x17
c.lui x14, 0x1e
li x10, 2415919063
lb x17, 2(x10)
li x9, 2415919047
amomax.w.aq x14, x15, (x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x16, x16, 6
max x20, x17, x20
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f19, f18, f13, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919066
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x16, x18, (x11)
li x14, -1 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x14, x13
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 12(x9)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x19, x18, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f19, f16, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919049
lh x16, 13(x10)
fltq.d x14, f13, f19
csrrs x13, fflags, x0
c.xor x14, x13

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