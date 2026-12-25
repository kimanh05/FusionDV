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
li x13, 0x9eba05d96615f238
li x14, 0xd91e243513e453ae
li x15, 0x65000b956b60f852
li x16, 0x5b149a082fc7d1a
li x17, 0x8f496a9ca74c5670
li x18, 0x7db09871a53511d1
li x19, 0x44ac73453f52cd2c
li x20, 0xb22e346c80a3013c
li x8, 0x85afea6d79387d3e
fmv.d.x f13, x8
li x8, 0x53613030895ef044
fmv.d.x f14, x8
li x8, 0xb0a97c852ac00c48
fmv.d.x f15, x8
li x8, 0x4348e2e98f83e1ca
fmv.d.x f16, x8
li x8, 0x1643b3fa7341008e
fmv.d.x f17, x8
li x8, 0x2d539024c677aa69
fmv.d.x f18, x8
li x8, 0xcc8aafd6ee8aafda
fmv.d.x f19, x8
li x8, 0xe298f83f5bff3b65
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xdbde24d40ab67087
sd x10, 0(x9)
li x10, 0x9ad6df7e3ec3d5ea
sd x10, 8(x9)
li x10, 0x12bc59eca8ef7159
sd x10, 16(x9)
li x10, 0x85512ab511405607
sd x10, 24(x9)
li x10, 0x225922cd66a95141
sd x10, 32(x9)
li x10, 0x83a7dd36c40bfb21
sd x10, 40(x9)
li x10, 0xfd033ba6d5c8394c
sd x10, 48(x9)
li x10, 0x3b0f8a0014f03f99
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x19
csrrs x18, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhsu x13, x13, x17
li x19, -1 # SDModel boundary_value: integer boundary operand
sh2add x15, x19, x18
fcvt.wu.d x14, f17, dyn
csrrs x14, fflags, x0
ctzw x15, x15
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x20, x19, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f18, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
sub x16, x16, x17
li x12, 2415919059
lb x16, 12(x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f18, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fleq.d x20, f17, f20
csrrs x13, fflags, x0
li x11, 2415919066
amominu.w.rl x20, x14, (x11)
mulw x16, x14, x18
fcvt.l.d x16, f20, rmm
csrrs x17, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
ori x16, x15, 681
fmv.x.w x13, f13
csrrs x20, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x14, 12(sp)
li x2, 2415919063
c.ldsp x16, 0(sp)
clzw x19, x19
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x17, 0
fcvt.l.s x20, f19, rup
csrrs x19, fflags, x0
srai x16, x18, 60
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
srai x18, x13, 11
li x13, 1 # SDModel boundary_value: integer boundary operand
cpopw x17, x13
bseti x20, x17, 4
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 13(x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -1983498678919853712 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -1549963258711311146 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f20, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x20, x19, x16
bclr x16, x19, x19
fleq.d x14, f20, f18
csrrs x13, fflags, x0
fle.s x16, f14, f20
csrrs x20, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x15, x20, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x13, x13
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x17, x17, x18
srlw x17, x18, x17
sh2add.uw x20, x13, x20
fleq.s x20, f15, f17
csrrs x20, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
andi x13, x17, 1091
srlw x18, x18, x14
fnmsub.d f18, f18, f20, f16, rtz
csrrs x17, fflags, x0
fcvt.s.w f19, x13, dyn
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.s f16, f17, f19
csrrs x14, fflags, x0
sraiw x17, x16, 20
fcvt.lu.s x19, f17, rne
csrrs x13, fflags, x0
c.li x13, 5
fadd.s f16, f20, f15, rne
csrrs x13, fflags, x0
fli.s f16, 0x1.0p-15
csrrs x14, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
bext x18, x13, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x17, x16, (x9)
fmaxm.d f13, f17, f13
csrrs x16, fflags, x0
lui x18, 704512
fcvt.lu.s x18, f17, rmm
csrrs x20, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x16, x14, x13
fence.i
add x13, x18, x13
li x19, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x19
csrrs x20, fflags, x0
fli.s f19, 1.0
csrrs x16, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x14, -15
fround.s f19, f18, rmm
csrrs x17, fflags, x0
li x9, 2415919068
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x20, x17, (x9)
c.srai x15, 8
li x8, 2415919061
lw x14, 11(x8)
mulw x20, x13, x14
clz x18, x15
sh2add.uw x13, x15, x17
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 8(sp)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x15, rne
csrrs x16, fflags, x0
li x18, 1
csrrw x17, frm, x18
li x10, 2415919065
sw x16, 14(x10)
fmul.s f15, f15, f14, rne
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f16, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919058
sd x13, 0(x11)
lui x15, 847872
addi x13, x18, 1077
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x16, x14, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f13, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 4(x12)
srl x18, x13, x14
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
maxu x19, x19, x13
bclr x18, x17, x13
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x13, x20, x15
mulw x19, x20, x18
slt x20, x20, x19
fclass.d x13, f13
csrrs x14, fflags, x0
li x10, 2415919045
amoand.d x14, x18, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
bseti x20, x15, 26
fsub.d f17, f13, f14, rmm
csrrs x14, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
bseti x20, x20, 30
fadd.d f14, f15, f16, rne
csrrs x19, fflags, x0
fcvt.s.l f15, x15, rup
csrrs x19, fflags, x0
fclass.d x14, f17
csrrs x17, fflags, x0
fli.s f14, 0.375
csrrs x20, fflags, x0
bexti x14, x15, 63
remuw x16, x16, x19
sh3add x17, x20, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x18, x16
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x14, x15, 43
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x18, x15, x19
feq.d x15, f19, f13
csrrs x17, fflags, x0
fsgnjx.s f18, f15, f18
csrrs x13, fflags, x0
li x9, 2415919050
lw x17, 15(x9)
add x17, x14, x13
xori x18, x19, 1956
fmv.x.d x17, f20
csrrs x19, fflags, x0
clzw x13, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f18, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
ctzw x15, x19
fence.i
flt.d x20, f18, f18
csrrs x14, fflags, x0
li x9, 2415919037
amoand.d.rl x18, x13, (x9)
sraiw x13, x16, 9
li x12, 2415919045
fld f17, 2(x12)
csrrs x19, fflags, x0
c.ebreak
ctz x13, x18
mulh x19, x18, x15
fsgnjn.d f15, f16, f16
csrrs x19, fflags, x0
divw x16, x13, x17
li x8, 2415919060
amominu.d.rl x16, x20, (x8)
li x2, 2415919048
c.ldsp x14, 16(sp)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w x13, x19, (x10)
sh1add x18, x17, x15
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x15, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1887885507640259423 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f16, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x18, x13, x18
c.ebreak
fmv.x.w x17, f14
csrrs x14, fflags, x0
li x12, 2415919034
li x19, 1 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x19, x19, (x12)
fltq.s x20, f16, f19
csrrs x19, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x15, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f18, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x16
csrrs x19, fflags, x0
fnmsub.d f16, f17, f17, f13, rdn
csrrs x18, fflags, x0
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x15, 4(x10)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x15, dyn
csrrs x19, fflags, x0
li x11, 2415919051
amoand.d.rl x15, x20, (x11)
fsqrt.d f19, f15, rmm
csrrs x18, fflags, x0
addi x15, x14, -666
li x20, 0 # SDModel boundary_value: integer boundary operand
sltu x19, x20, x13
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x16, x14, x18
fsgnj.d f16, f16, f17
csrrs x20, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x19, x15, x17
li x11, 2415919051
amoadd.d x17, x15, (x11)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x13, x20, 627
li x8, 2415919058
lb x19, 3(x8)
fcvt.s.d f16, f13, dyn
csrrs x14, fflags, x0
fsub.d f15, f13, f18, rdn
csrrs x16, fflags, x0
cpopw x15, x14
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x14, x16, x20
fcvt.d.wu f16, x13
csrrs x16, fflags, x0
binvi x17, x18, 46
li x16, 0 # SDModel boundary_value: integer boundary operand
srliw x14, x16, 30
mulhu x13, x17, x16
csrrci x18, dscratch0, 4
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f18, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.ebreak
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x19, x20, (x8)
mul x18, x19, x20
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x18, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f16, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919041
c.ldsp x13, 8(sp)
fminm.d f17, f20, f20
csrrs x19, fflags, x0
mulw x17, x18, x17
ori x19, x17, -633
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f14, f19, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.s f16, f13, f17
csrrs x13, fflags, x0
fence.tso
fminm.s f16, f18, f13
csrrs x19, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
minu x20, x18, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 16(x10)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x13, x17, (x8)
sllw x19, x16, x18
cpop x18, x19
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x20, rmm
csrrs x14, fflags, x0
li x9, 2415919049
sd x19, 16(x9)
c.xor x15, x15
sh2add x13, x16, x20
divuw x15, x16, x13
div x18, x20, x18
c.addi16sp sp, 16
c.subw x15, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmv.x.d x20, f18
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
fminm.d f19, f14, f18
csrrs x20, fflags, x0
div x15, x17, x16
clzw x15, x15
fence.i
li x19, 1 # SDModel boundary_value: integer boundary operand
or x18, x19, x14
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 16(x10)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x13, x20
add.uw x19, x13, x20
fadd.s f13, f19, f16, rup
csrrs x16, fflags, x0
fsub.d f18, f19, f16, rmm
csrrs x17, fflags, x0
addi x19, x20, -1089
li x11, 2415919058
amomaxu.d.aqrl x19, x18, (x11)
xor x15, x14, x15
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x15, x16
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f19, 16(x11)
csrrs x13, fflags, x0
fcvt.lu.s x14, f20, rup
csrrs x19, fflags, x0
fli.d f17, 0x1.0p-15
csrrs x14, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f19, f16, f13, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919038
amomax.w.rl x14, x18, (x11)
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 12(x8)
fminm.d f18, f15, f20
csrrs x14, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
or x13, x15, x16
li x10, 2415919071
li x13, 0 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x13, x15, (x10)
flt.s x15, f19, f19
csrrs x16, fflags, x0
fnmadd.d f16, f19, f14, f19, dyn
csrrs x17, fflags, x0
fence.i
fleq.d x17, f17, f15
csrrs x16, fflags, x0
li x10, 2415919053
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x17, x15, (x10)
slti x17, x16, -1860
li x2, 2415919056
c.ldsp x16, 16(sp)
bset x16, x15, x15
li x13, -1 # SDModel boundary_value: integer boundary operand
sllw x13, x13, x17
fence.i
add.uw x16, x15, x14
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x17, x18, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f13, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919035
li x19, 1 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x19, x13, (x12)
li x18, 0 # SDModel boundary_value: integer boundary operand
srli x20, x18, 35
li x19, 0 # SDModel boundary_value: integer boundary operand
sll x14, x19, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x15, 8(sp)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sra x13, x20, x16
li x11, 2415919065
sd x15, 9(x11)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x15, 46
ctz x19, x19
ori x20, x18, 293
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 8(sp)
li x10, 2415919034
li x16, 0 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x16, x17, (x10)
li x14, 1 # SDModel boundary_value: integer boundary operand
mulw x15, x14, x18
clz x15, x17
fmadd.s f20, f14, f14, f19, rup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f16, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919069
amoswap.w.rl x15, x18, (x9)
c.nop
fcvt.s.wu f19, x13, dyn
csrrs x17, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x15, 7
lui x20, 45056
fence.i
fsgnjn.d f15, f19, f18
csrrs x17, fflags, x0
lui x17, 532480
fcvt.lu.d x16, f18, rup
csrrs x14, fflags, x0
srl x20, x14, x20
sll x18, x19, x18
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x17, x13, x13
fminm.d f20, f17, f17
csrrs x17, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x12)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 0(x10)
fround.s f16, f14, dyn
csrrs x20, fflags, x0
fcvt.wu.d x18, f20, rdn
csrrs x18, fflags, x0
li x9, 2415919057
amoswap.w.aqrl x14, x13, (x9)
li x14, -1 # SDModel boundary_value: integer boundary operand
sltiu x17, x14, -1099
li x9, 2415919035
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x16, x13, (x9)
froundnx.s f20, f15, rtz
csrrs x17, fflags, x0
c.ebreak
li x11, 2415919070
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x19, x17, (x11)
c.li x20, 23
add x14, x15, x13
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x19, rup
csrrs x15, fflags, x0
fmv.d.x f19, x14
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -5567263714123085095 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f17, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 0
csrrc x17, frm, x15
c.li x20, -19
divw x14, x16, x13
fmul.s f14, f15, f18, rmm
csrrs x19, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x18, rmm
csrrs x18, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x16, 9
fcvt.d.s f14, f14
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x13, 12
li x11, 2415919052
lh x16, 3(x11)
bclri x20, x17, 48
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
addi x18, x19, 204
c.addiw x17, 17
fmsub.s f13, f17, f18, f18, dyn
csrrs x19, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
clz x17, x17
li x10, 2415919032
amominu.d.aq x20, x20, (x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f18, f17, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.d.lu f19, x13, rdn
csrrs x17, fflags, x0
fleq.d x16, f17, f16
csrrs x14, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add x16, x17, x15
csrrwi x18, fcsr, 5
fadd.d f19, f13, f14, rne
csrrs x17, fflags, x0
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x14, x18, x14
fcvt.wu.d x16, f15, dyn
csrrs x16, fflags, x0
fltq.s x15, f18, f13
csrrs x20, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x16, x13, x17
fmv.d.x f15, x18
csrrs x17, fflags, x0
sext.h x13, x17
xori x20, x20, -1895
c.ebreak
li x11, 2415919063
li x15, 1 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x15, x19, (x11)
fli.s f19, 0.875
csrrs x16, fflags, x0
fnmsub.d f17, f16, f13, f18, dyn
csrrs x16, fflags, x0
fleq.s x14, f13, f15
csrrs x20, fflags, x0
c.nop
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 16(sp)
csrrsi x14, instret, 7
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f15, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.d.w f15, x16
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srli x14, x19, 2
fsgnj.s f16, f19, f18
csrrs x15, fflags, x0
c.or x13, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x15, rne
csrrs x17, fflags, x0
fmaxm.s f18, f17, f19
csrrs x14, fflags, x0
binvi x18, x17, 61
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 6(x10)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x13, x13, x14
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 14(x8)
csrrs x18, fflags, x0
sll x17, x16, x16
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x19, x17
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x11)
fltq.s x20, f18, f18
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f16, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
srai x14, x13, 8
li x12, 2415919064
amoadd.d.aqrl x13, x17, (x12)
fence.i
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x15, x14, -1722
li x18, -7763925879359758848
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x20, dscratch1, x18
li x11, 2415919054
c.lw x13, 16(x11)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x13, x15, x17
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x19, x15, (x8)
li x12, 2415919063
amomaxu.w x20, x18, (x12)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
xor x13, x20, x15
sh3add x18, x14, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1425047898 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1995043712 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f17, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
sh3add x20, x16, x19
sext.h x18, x17
fmin.d f17, f19, f20
csrrs x16, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x20, 31
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f18, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmax.d f14, f19, f19
csrrs x19, fflags, x0
li x9, 2415919037
amomin.w.aq x20, x14, (x9)
fleq.s x19, f19, f17
csrrs x16, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
maxu x18, x19, x18
ctz x16, x15
fcvt.s.d f20, f19, dyn
csrrs x14, fflags, x0
fmin.d f18, f18, f17
csrrs x19, fflags, x0
li x14, -3988913842794528482
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x15, time, x14
srai x20, x19, 15
bext x18, x17, x20
froundnx.d f18, f15, rdn
csrrs x16, fflags, x0
add.uw x17, x13, x19
li x9, 2415919046
c.sw x15, 0(x9)
fcvt.l.d x19, f19, rdn
csrrs x20, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
add x14, x20, x15
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x16, x19, (x8)
fmax.d f16, f20, f14
csrrs x18, fflags, x0
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 9(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f13, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.sub x15, x14
li x15, 1 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f13, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sll x20, x17, x13
cpop x20, x19
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x19, x13
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
addiw x17, x13, 408
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x14, x14, x20
li x18, 1 # SDModel boundary_value: integer boundary operand
clzw x13, x18
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x16, x13
fcvt.s.w f15, x13, rup
csrrs x13, fflags, x0
sltiu x13, x16, 1049
fcvt.d.wu f17, x17
csrrs x15, fflags, x0
li x12, 2415919052
flw f17, 11(x12)
csrrs x15, fflags, x0
fence i, w
li x11, 2415919066
sd x15, 0(x11)
fnmadd.d f19, f15, f15, f13, dyn
csrrs x19, fflags, x0
fclass.d x18, f18
csrrs x18, fflags, x0
li x12, 2415919071
fld f16, 4(x12)
csrrs x13, fflags, x0
li x9, 2415919043
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x14, x20, (x9)
c.nop
slliw x20, x16, 19
addi x16, x15, -1731
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f13, f18, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
feq.d x18, f19, f14
csrrs x20, fflags, x0
mul x16, x16, x13
fnmsub.s f17, f19, f18, f19, rmm
csrrs x15, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 8(x9)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x19, x13, 462
li x18, -1 # SDModel boundary_value: integer boundary operand
slt x16, x18, x14
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 7(x12)
csrrs x16, fflags, x0
fcvt.d.w f15, x14
csrrs x13, fflags, x0
c.subw x14, x14
bclr x20, x13, x18
li x12, 2415919054
amoand.w.aqrl x16, x18, (x12)
li x8, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 2(x8)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x18, x19
srliw x20, x15, 25
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x16, x14
li x9, 2415919039
amoswap.w.aq x13, x18, (x9)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x20, x17, x13
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x19, x19
li x16, 596871358239571595
csrrw x19, dscratch1, x16
li x11, 2415919069
li x19, -1 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x19, x18, (x11)
li x2, 2415919067
c.sdsp x16, 8(sp)
fclass.s x18, f17
csrrs x16, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x18, x17, 10
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x15, 0(sp)
fence.i
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x17, x13, x18
andi x19, x16, -1814
fence.i
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 9(x8)
csrrs x13, fflags, x0
li x8, 2415919059
amoswap.w.rl x16, x20, (x8)
c.or x14, x13
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 7(x10)
csrrs x19, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
mulw x17, x13, x19
c.sub x13, x14
froundnx.d f13, f20, dyn
csrrs x16, fflags, x0
li x8, 2415919043
amoand.w.rl x20, x14, (x8)
fmul.s f14, f14, f14, rtz
csrrs x13, fflags, x0
fmul.d f13, f15, f20, dyn
csrrs x19, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x19, x18
fsqrt.s f18, f20, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f13, f15, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
divw x20, x13, x15
fminm.s f20, f19, f13
csrrs x16, fflags, x0
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 6(x10)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.rl x18, x13, (x9)
ctz x18, x19
fcvt.s.lu f20, x14, dyn
csrrs x15, fflags, x0
mulhu x17, x14, x14
fmaxm.s f18, f19, f15
csrrs x17, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctzw x14, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f20, f15, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919043
sh x13, 3(x10)
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 9(x9)
fence.i
feq.s x16, f13, f16
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f13, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
ctzw x19, x13
fminm.d f19, f15, f16
csrrs x18, fflags, x0
fence.i
c.addw x13, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 0(x10)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x14, x16, (x11)
li x19, 1 # SDModel boundary_value: integer boundary operand
ctz x20, x19
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x13, x20
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x15, x16, x20
fence.i
fmin.s f14, f19, f20
csrrs x15, fflags, x0
divu x20, x14, x13
fmv.d.x f13, x20
csrrs x20, fflags, x0
fsgnj.s f14, f14, f17
csrrs x18, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x13, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f15, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnjx.d f14, f16, f15
csrrs x18, fflags, x0
fcvt.l.s x14, f14, rdn
csrrs x16, fflags, x0
flt.s x18, f18, f16
csrrs x18, fflags, x0
fltq.s x14, f14, f17
csrrs x18, fflags, x0
fclass.d x18, f17
csrrs x14, fflags, x0
li x8, 2415919039
amomax.w.rl x16, x15, (x8)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x14, x13
fmul.d f16, f13, f13, dyn
csrrs x14, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
add x14, x14, x13
fcvt.lu.d x20, f17, rdn
csrrs x20, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x18, x19, 63
fnmadd.d f18, f19, f14, f15, rtz
csrrs x19, fflags, x0
sltu x15, x18, x17
li x11, 2415919047
fsd f16, 8(x11)
csrrs x20, fflags, x0
c.addi x17, -13
li x20, 1 # SDModel boundary_value: integer boundary operand
bext x19, x20, x14
fmin.s f16, f15, f19
csrrs x15, fflags, x0
li x9, 2415919061
amominu.w.rl x19, x19, (x9)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
fsgnjx.d f16, f20, f15
csrrs x14, fflags, x0
fsgnjn.d f15, f16, f19
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f15, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fdiv.s f16, f15, f17, dyn
csrrs x18, fflags, x0
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x19, 4(x9)
addiw x16, x14, 719
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x19, x19, x13
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x19, x17, x16
li x15, 1945329139289542488
csrrc x16, dscratch0, x15
fence.i
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 7(x11)
csrrs x14, fflags, x0
c.ebreak
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f19, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -2883803747016349108 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -8235299493394141432 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f13, f17, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclri x19, x16, 50
fcvt.w.d x14, f16, dyn
csrrs x16, fflags, x0
fence.tso
li x8, 2415919055
amomax.d.aq x17, x20, (x8)
fence.i
ori x20, x13, 1092
fleq.s x17, f15, f18
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x15, x19, 53
addiw x15, x17, 1352
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f17, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
sub x20, x14, x17
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x14, x20, (x10)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x13, x20, 17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f19, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x16, x20, 3
add.uw x13, x17, x14
fnmadd.d f16, f13, f15, f16, rne
csrrs x13, fflags, x0
li x9, 2415919071
amomin.d.rl x18, x13, (x9)
fence.i
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 4(x10)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.rl x19, x20, (x8)
fcvt.s.l f13, x18, rne
csrrs x14, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x18
csrrs x18, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x20, 8(sp)
froundnx.d f20, f17, rmm
csrrs x13, fflags, x0
fence.i
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x20, x20, (x10)
li x20, 1 # SDModel boundary_value: integer boundary operand
sraiw x18, x20, 26
sh1add.uw x15, x19, x14
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
bexti x15, x16, 0
li x9, 2415919055
amominu.w.aqrl x20, x20, (x9)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
bset x15, x14, x17
fmadd.s f18, f15, f18, f18, dyn
csrrs x17, fflags, x0
mulh x14, x14, x16
subw x19, x18, x17
cpop x20, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
slli.uw x15, x17, 12
srl x19, x17, x15
fleq.d x18, f16, f16
csrrs x18, fflags, x0
flt.d x15, f13, f18
csrrs x16, fflags, x0
fltq.s x15, f15, f17
csrrs x14, fflags, x0
fle.d x13, f19, f20
csrrs x20, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
bclri x13, x19, 24
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x20, dyn
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.w.d x15, f20, rmm
csrrs x20, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 4(sp)
fmadd.s f20, f20, f17, f13, dyn
csrrs x18, fflags, x0
and x19, x17, x18
li x10, 2415919057
amoand.d.aqrl x19, x17, (x10)
c.srli x13, 57
li x15, 1 # SDModel boundary_value: integer boundary operand
ctzw x18, x15
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x20, 16(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
sh3add x20, x17, x19
c.ebreak
li x11, 2415919057
lhu x18, 4(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.srli x14, 28
li x8, 2415919058
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x17, x18, (x8)
fmul.d f15, f18, f16, rup
csrrs x13, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x18, x17, 7
lui x20, 114688
fmv.w.x f18, x17
csrrs x15, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
addi x16, x19, 479
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f14, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919067
sd x13, 2(x10)
div x15, x18, x13
fcvt.wu.d x14, f19, dyn
csrrs x14, fflags, x0
divw x16, x18, x15
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f18, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
sub x18, x19, x19
c.nop
fcvt.wu.d x19, f15, dyn
csrrs x16, fflags, x0
li x11, 2415919035
amoxor.w.aqrl x15, x20, (x11)
maxu x20, x15, x16
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x15, x14, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f18, f16, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x17, x13, x15
slti x13, x14, -1344
mulw x20, x17, x18
sh1add.uw x17, x13, x17
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
add x18, x17, x16
bext x17, x19, x14
li x9, 2415919052
lwu x14, 0(x9)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x16, x13, 175
c.sub x13, x13
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x16, x20, x18
li x10, 2415919068
c.sd x13, 0(x10)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x20, rmm
csrrs x19, fflags, x0
li x9, 2415919039
amominu.w x19, x20, (x9)
fcvt.wu.s x13, f19, rne
csrrs x19, fflags, x0
fcvt.d.s f16, f20
csrrs x14, fflags, x0
fmin.d f19, f15, f17
csrrs x18, fflags, x0
fclass.d x18, f20
csrrs x17, fflags, x0
fnmadd.s f20, f16, f19, f15, dyn
csrrs x15, fflags, x0
li x2, 2415919065
c.ldsp x19, 8(sp)
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f17, 8(x8)
csrrs x17, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x19, x19, 778
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x15, x15
fcvt.d.w f19, x14
csrrs x16, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x20, x15
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 8(x11)
li x12, 2415919068
amominu.w.rl x19, x17, (x12)
c.slli x14, 1
fmv.x.w x15, f16
csrrs x18, fflags, x0
sllw x18, x17, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f17, f20, f16, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
remw x14, x14, x18
slti x20, x17, -738
fcvt.l.s x14, f14, rdn
csrrs x18, fflags, x0
fcvt.d.wu f13, x20
csrrs x14, fflags, x0
li x11, 2415919072
fsd f18, 7(x11)
csrrs x16, fflags, x0
li x12, 2415919053
amoand.w.aq x17, x16, (x12)
cpopw x15, x19
fnmadd.s f15, f13, f13, f18, dyn
csrrs x13, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x18, x19, (x10)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
max x15, x15, x16
li x15, 0 # SDModel boundary_value: integer boundary operand
sh2add x14, x15, x18
li x8, 2415919048
lb x18, 8(x8)
div x16, x18, x16
fmv.x.w x14, f18
csrrs x16, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
add.uw x13, x17, x16
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x20, rne
csrrs x14, fflags, x0
fcvt.s.d f18, f16, rup
csrrs x13, fflags, x0
fcvt.s.wu f20, x13, rup
csrrs x19, fflags, x0
c.add x15, x14
remw x14, x13, x19
fltq.d x16, f19, f17
csrrs x17, fflags, x0
cpop x16, x18
c.addiw x19, 20
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x17, x13
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
addi x20, x14, -518
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x17, x13, (x8)
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 2(x12)
li x19, -1 # SDModel boundary_value: integer boundary operand
minu x20, x19, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2231183505 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 931168427 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f16, f20, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f13, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.s f18, f18, f16
csrrs x14, fflags, x0
c.nop
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctzw x19, x13
srli x15, x17, 2
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x14, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -640102906589234157 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f17, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srai x13, 44
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x17, -4
fmin.d f17, f15, f16
csrrs x15, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sraw x18, x14, x19
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x18, x16, 6
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
li x11, 2415919051
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x16, x19, (x11)
li x8, 2415919070
lw x17, 6(x8)
fence.i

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