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
li x13, 0xe6d589064af56176
li x14, 0x556e1d5f6e5cf8ff
li x15, 0xdbecf7cb48035f8a
li x16, 0x51fcdf6b55b69069
li x17, 0xc311e82d807d833
li x18, 0x668d28353cbaa887
li x19, 0x327efa84d23b780e
li x20, 0x48a37378a87bdf34
li x8, 0x8d4669d50b8feb27
fmv.d.x f13, x8
li x8, 0xb623b78fc111da84
fmv.d.x f14, x8
li x8, 0xdce9551f2f238091
fmv.d.x f15, x8
li x8, 0xb7dab240bef600b1
fmv.d.x f16, x8
li x8, 0x88827a6f2aed4ab1
fmv.d.x f17, x8
li x8, 0x9fce0a2d49723961
fmv.d.x f18, x8
li x8, 0xe65ab759943b7c11
fmv.d.x f19, x8
li x8, 0x4e145536067280d4
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd912af3617456d4c
sd x10, 0(x9)
li x10, 0x64ad0eee268d3647
sd x10, 8(x9)
li x10, 0x6b4d47992ccc0efb
sd x10, 16(x9)
li x10, 0xaaa0a114d4ba28bf
sd x10, 24(x9)
li x10, 0xfb8e9733a4499533
sd x10, 32(x9)
li x10, 0x77933fd4d4565933
sd x10, 40(x9)
li x10, 0x550a1d7a8ad90ebe
sd x10, 48(x9)
li x10, 0xd401e7ca950e928
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fltq.d x17, f16, f15
csrrs x18, fflags, x0
c.lui x16, 0x15
c.nop
fmv.d.x f15, x20
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f13, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x14, x19, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.w.s x20, f17, rup
csrrs x15, fflags, x0
li x2, 2415919050
c.swsp x14, 8(sp)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x18
csrrs x17, fflags, x0
li x8, 2415919037
amomaxu.d.aq x17, x16, (x8)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x19, x18, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f17, f20, f16, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fnmadd.d f20, f16, f13, f13, rmm
csrrs x16, fflags, x0
li x15, -8088850059023984640
csrrs x14, cycle, x15
li x17, -1 # SDModel boundary_value: integer boundary operand
sext.h x17, x17
fleq.s x16, f15, f16
csrrs x16, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x18, x14, 29
fsub.s f15, f16, f13, rup
csrrs x18, fflags, x0
maxu x15, x13, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f20, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
remw x14, x19, x14
li x8, 2415919049
amoxor.w.aq x13, x18, (x8)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x14, 18
li x11, 2415919049
amomax.w.aqrl x17, x13, (x11)
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x20, x14
fnmsub.s f19, f16, f16, f14, rmm
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
slli.uw x19, x14, 15
li x9, 2415919058
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x20, x17, (x9)
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x17, 0(sp)
fmv.d.x f17, x15
csrrs x14, fflags, x0
sext.b x14, x15
c.slli x15, 25
fmv.w.x f14, x15
csrrs x13, fflags, x0
fence.tso
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x16, x18, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
zext.h x15, x14
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x19
csrrs x19, fflags, x0
fence r, w
flt.d x16, f14, f18
csrrs x20, fflags, x0
li x2, 2415919071
c.ldsp x14, 8(sp)
slliw x17, x15, 5
fnmsub.s f13, f18, f14, f13, rup
csrrs x20, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x14, x16
srliw x17, x19, 11
subw x16, x13, x13
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x16, x18, x19
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x19, x20, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x19, x19, (x11)
li x15, 0 # SDModel boundary_value: integer boundary operand
mul x17, x15, x19
li x10, 2415919057
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x20, x20, (x10)
srliw x14, x19, 26
li x9, 2415919072
amomax.w.aqrl x15, x19, (x9)
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x17, 4(x10)
li x2, 2415919066
c.lwsp x18, 0(sp)
fmsub.d f15, f18, f15, f15, rne
csrrs x19, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x16, x16, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919045
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x15, x14, (x10)
fleq.d x16, f20, f19
csrrs x16, fflags, x0
sltiu x15, x20, 947
li x11, 2415919070
amomax.w x13, x15, (x11)
slli.uw x17, x13, 25
fsgnjn.s f17, f13, f14
csrrs x20, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 16(x8)
li x8, 2415919046
amomin.w.aqrl x14, x16, (x8)
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x19, x19
fence.i
c.sub x15, x15
fcvt.wu.s x17, f15, dyn
csrrs x18, fflags, x0
c.li x17, 3
li x14, 0 # SDModel boundary_value: integer boundary operand
sh3add x20, x14, x20
sraiw x20, x19, 26
sh2add.uw x17, x14, x16
li x16, 0 # SDModel boundary_value: integer boundary operand
minu x14, x16, x14
c.addi x19, 9
slli.uw x15, x17, 57
addi x19, x18, -1033
div x14, x16, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x9, 2415919035
amomax.d x18, x14, (x9)
fcvt.lu.s x19, f13, rmm
csrrs x20, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
c.mv x16, x20
fround.d f16, f15, rmm
csrrs x13, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x20, x19, -947
fsqrt.s f20, f13, dyn
csrrs x20, fflags, x0
fence.tso
froundnx.s f19, f19, rdn
csrrs x16, fflags, x0
fadd.d f15, f19, f16, rmm
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f13, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fleq.s x14, f17, f20
csrrs x18, fflags, x0
fcvt.l.s x20, f17, rdn
csrrs x19, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x14, x17, 40
srl x18, x16, x15
li x16, 1 # SDModel boundary_value: integer boundary operand
bext x20, x16, x15
fcvt.d.l f17, x17, rup
csrrs x16, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sh2add x15, x16, x18
fnmadd.s f18, f13, f20, f15, rtz
csrrs x13, fflags, x0
maxu x19, x14, x14
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sra x15, x16, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f20, f15, f20, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
ori x18, x18, -527
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f20, f14, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
bexti x20, x16, 25
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x19, rne
csrrs x14, fflags, x0
divuw x15, x14, x16
fcvt.d.wu f14, x17
csrrs x15, fflags, x0
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x18, x18
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 16(x8)
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 16(x9)
li x14, 1 # SDModel boundary_value: integer boundary operand
sll x16, x14, x18
fmadd.d f20, f13, f20, f16, rtz
csrrs x15, fflags, x0
froundnx.s f15, f15, rtz
csrrs x15, fflags, x0
fltq.d x13, f15, f16
csrrs x20, fflags, x0
binvi x14, x14, 14
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
flt.d x14, f13, f13
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f17, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fsgnjn.s f15, f13, f16
csrrs x17, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x15, x15, x13
li x11, 2415919040
lb x19, 12(x11)
c.nop
li x19, -1 # SDModel boundary_value: integer boundary operand
addi x16, x19, 1835
li x9, 2415919072
amomax.w.aq x17, x17, (x9)
li x11, 2415919054
amoswap.w x18, x15, (x11)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x18, x20, 59
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f19, f17, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x13, x18, 30
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f13, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
fmin.d f19, f15, f18
csrrs x16, fflags, x0
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 14(x9)
fleq.d x14, f17, f15
csrrs x20, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x14, x13, x19
mulh x17, x20, x20
fsgnjx.s f19, f14, f19
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
ctzw x14, x15
froundnx.d f16, f15, dyn
csrrs x14, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x15, x20, (x9)
fence.i
li x20, 1 # SDModel boundary_value: integer boundary operand
subw x18, x20, x19
fsgnjn.d f20, f13, f19
csrrs x13, fflags, x0
rem x16, x16, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f16, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f17, f16, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.l.d x20, f16, rmm
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f18, f16, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919053
fsw f17, 3(x11)
csrrs x20, fflags, x0
fnmsub.s f18, f18, f17, f16, dyn
csrrs x15, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
ori x17, x13, -161
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f17, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
bext x20, x18, x14
li x12, 2415919039
c.sw x15, 4(x12)
fence.i
fsgnjn.d f19, f17, f19
csrrs x18, fflags, x0
li x14, 7
csrrs x13, fflags, x14
slt x16, x15, x20
sh1add.uw x13, x16, x17
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x14, x14, x19
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f18, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
sh1add.uw x16, x20, x13
fcvt.w.d x17, f13, rdn
csrrs x17, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x14, x15, (x10)
fmadd.d f19, f13, f19, f19, rne
csrrs x13, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x13, 38
c.slli x20, 4
addi x14, x20, -376
feq.s x16, f16, f14
csrrs x20, fflags, x0
fence.tso
li x18, 1 # SDModel boundary_value: integer boundary operand
addi x13, x18, -769
li x8, 2415919044
lh x19, 8(x8)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x17, x18, x16
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 2(x8)
fmv.w.x f18, x19
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 0(x9)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x15, x13
fadd.s f13, f15, f13, rne
csrrs x17, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
mulhsu x20, x15, x17
li x15, 1 # SDModel boundary_value: integer boundary operand
addiw x19, x15, 1943
li x9, 2415919060
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x19, x15, (x9)
fltq.d x17, f15, f20
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f17, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f15, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmin.s f16, f18, f18
csrrs x20, fflags, x0
fround.d f18, f18, rne
csrrs x13, fflags, x0
fnmsub.d f14, f16, f19, f19, dyn
csrrs x17, fflags, x0
slt x15, x19, x20
c.xor x13, x13
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.rl x19, x13, (x10)
li x13, -1 # SDModel boundary_value: integer boundary operand
andi x13, x13, 1402
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 14(x11)
fmsub.s f13, f18, f20, f16, rup
csrrs x15, fflags, x0
bclr x20, x19, x19
slt x19, x17, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f15, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
mulhu x19, x14, x18
sh1add.uw x16, x16, x15
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x19, x17
divw x15, x14, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919067
lw x18, 4(x10)
slli.uw x14, x18, 12
mulhsu x14, x20, x16
li x8, 2415919057
amomax.w x19, x14, (x8)
fence.i
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x18, x16, (x12)
addiw x15, x15, 785
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x20, rne
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f14, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.wu.d x16, f17, dyn
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x15, x13
fltq.d x13, f17, f18
csrrs x20, fflags, x0
fmv.d.x f18, x17
csrrs x16, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.b x15, x15
li x2, 2415919059
c.lwsp x14, 4(sp)
li x20, 1 # SDModel boundary_value: integer boundary operand
clzw x14, x20
c.srli x14, 20
fadd.d f16, f16, f17, rmm
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 7447261464088574604 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 5257064476272796538 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f17, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.d.s f18, f20
csrrs x20, fflags, x0
mulhsu x19, x19, x13
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x19, x19
clzw x14, x15
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x17, x17, x13
fmin.d f19, f19, f15
csrrs x18, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x16, x16
li x13, 40
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x15, fcsr, x13
fmin.d f19, f13, f15
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f14, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.wu.s x15, f15, rmm
csrrs x19, fflags, x0
srliw x20, x17, 11
mulw x18, x16, x20
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x12)
c.add x20, x14
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x20, 16(sp)
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 4(x8)
li x17, -1 # SDModel boundary_value: integer boundary operand
min x17, x17, x13
divuw x19, x20, x19
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x18, x14, 18
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x20, x19, (x9)
fsgnjn.d f17, f19, f13
csrrs x14, fflags, x0
flt.s x17, f18, f18
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f20, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x20, x18, (x10)
li x2, 2415919047
c.swsp x19, 8(sp)
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x14, 12(x8)
li x19, 0 # SDModel boundary_value: integer boundary operand
srai x16, x19, 45
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f15, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
divuw x17, x14, x18
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x20, x20, x13
li x19, -1 # SDModel boundary_value: integer boundary operand
sll x13, x19, x16
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add.uw x17, x19, x13
li x9, 2415919060
li x19, 0 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x19, x18, (x9)
li x2, 2415919051
c.swsp x15, 0(sp)
fcvt.d.w f14, x16
csrrs x18, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
max x17, x17, x20
fmaxm.s f18, f14, f19
csrrs x13, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x13, x19, 16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f13, f15, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x17, dyn
csrrs x13, fflags, x0
sltiu x19, x17, -2027
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x18, x13, x18
c.addi x18, 4
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x14, x15
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x19, 3(x12)
bclri x20, x14, 5
c.andi x14, -16
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f20, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.ebreak
mulhu x15, x15, x15
c.xor x13, x13
bclr x14, x14, x14
li x10, 2415919058
amominu.d.aq x20, x13, (x10)
srl x14, x17, x15
sext.h x14, x20
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x14, x20, (x8)
fcvt.d.lu f19, x19, rup
csrrs x14, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sub x16, x18, x15
mul x16, x17, x14
fsub.d f16, f20, f20, rne
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
addw x13, x20, x15
fence.i
fclass.d x14, f19
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f19, f15, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
divw x19, x13, x13
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x18, x17, 47
div x18, x15, x13
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x19, x17, 1319
fsgnjn.d f17, f19, f15
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binvi x14, x14, 11
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.aq x18, x19, (x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f13, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fclass.s x16, f13
csrrs x14, fflags, x0
fsub.d f16, f17, f13, rmm
csrrs x20, fflags, x0
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f13, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
cpop x13, x19
li x17, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x17, x17
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x13, x15, x13
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x13, x20, (x10)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 8(sp)
fli.d f20, 0.625
csrrs x13, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.aq x19, x14, (x11)
fmin.s f20, f19, f16
csrrs x15, fflags, x0
fmin.d f19, f20, f19
csrrs x16, fflags, x0
li x8, 2415919044
sb x16, 16(x8)
fence rw, w
slli.uw x13, x19, 50
fnmadd.s f17, f17, f15, f18, rmm
csrrs x17, fflags, x0
fmaxm.d f14, f15, f19
csrrs x14, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x13, x17, 20
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x20, x17, x19
orc.b x13, x19
li x20, 1 # SDModel boundary_value: integer boundary operand
binvi x20, x20, 36
li x19, 1 # SDModel boundary_value: integer boundary operand
slli x18, x19, 5
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x16, x14
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x13, 41
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x18, x13, 20
c.addiw x15, 15
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 8(x8)
c.or x13, x13
li x20, -1 # SDModel boundary_value: integer boundary operand
mulhsu x13, x20, x13
fence.i
li x9, 2415919071
amoadd.d x17, x14, (x9)
fnmadd.d f14, f17, f17, f20, dyn
csrrs x13, fflags, x0
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 1(x11)
csrrs x20, fflags, x0
c.slli x20, 28
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919055
lbu x18, 6(x9)
fcvtmod.w.d x17, f18, rtz
csrrs x14, fflags, x0
li x11, 2415919069
li x17, -1 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x17, x20, (x11)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x19, x18, x17
minu x16, x13, x19
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 16(x8)
li x11, 2415919034
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x20, x16, (x11)
sraiw x19, x19, 13
sraw x20, x18, x14
slt x18, x18, x16
fence ior, ow
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919072
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x15, x20, (x9)
li x11, 2415919042
sw x17, 13(x11)
li x8, 2415919043
c.ld x15, 8(x8)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binv x19, x16, x14
sltiu x20, x17, 483
remu x13, x17, x17
flt.d x19, f15, f13
csrrs x15, fflags, x0
li x11, 2415919067
amoand.w.aqrl x16, x19, (x11)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f15, f17, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.lui x17, 0xfffe4
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -6631850393220966735 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -6844022000370357548 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f13, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919044
lbu x19, 11(x12)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x20, dyn
csrrs x15, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x16, x19, 739
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f17, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.l.d x19, f18, rup
csrrs x15, fflags, x0
fence.i
or x13, x19, x16
li x10, 2415919043
amoswap.w.aq x20, x13, (x10)
clzw x20, x13
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f16, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fli.s f13, 0.875
csrrs x14, fflags, x0
c.nop
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sub x19, x20, x15
fminm.s f19, f19, f19
csrrs x13, fflags, x0
fcvt.lu.d x19, f13, rup
csrrs x14, fflags, x0
fcvt.s.w f20, x15, dyn
csrrs x20, fflags, x0
slli.uw x13, x18, 19
li x11, 2415919060
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x15, x19, (x11)
fmadd.d f19, f14, f17, f17, rup
csrrs x18, fflags, x0
fence.tso
minu x14, x16, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f19, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.subw x14, x14
ctz x17, x14
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x19, dyn
csrrs x15, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x20, 28
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f18, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x14, x15, 28
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f17, 5(x10)
csrrs x17, fflags, x0
binvi x18, x15, 56
bseti x19, x16, 51
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 320718940 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 470038255 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f17, f19, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x20, x13
li x8, 2415919058
fsd f15, 16(x8)
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
cpop x20, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f13, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f13, f16, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slti x16, x14, -1933
li x11, 2415919046
amomax.w.aqrl x19, x18, (x11)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x15, x14, (x10)
c.and x14, x14
c.addiw x13, 7
sub x17, x13, x17
orc.b x15, x15
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 8(x9)
fleq.s x17, f15, f19
csrrs x18, fflags, x0
li x9, 2415919050
flw f16, 2(x9)
csrrs x18, fflags, x0
fltq.d x17, f19, f19
csrrs x19, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x18, x16, x17
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
add x13, x15, x19
mulh x16, x15, x15
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x19, x18, x15
sext.b x16, x18
fcvt.l.d x15, f14, dyn
csrrs x20, fflags, x0
sllw x13, x13, x16
sltiu x20, x19, 1382
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f18, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
mul x19, x14, x13
fmax.s f17, f14, f16
csrrs x15, fflags, x0
fmax.s f15, f20, f16
csrrs x19, fflags, x0
fence.i
feq.s x19, f20, f20
csrrs x15, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x19, x13, (x8)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x14, x13
fence.i
li x13, 1 # SDModel boundary_value: integer boundary operand
add.uw x18, x13, x20
li x17, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x17
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.and x13, x15
fadd.s f16, f18, f18, rtz
csrrs x16, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x14, -19
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x18, rdn
csrrs x18, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x20
csrrs x19, fflags, x0
c.ebreak
li x16, 0 # SDModel boundary_value: integer boundary operand
add x18, x16, x17
fcvt.w.s x13, f19, dyn
csrrs x20, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x15, x14
xori x17, x20, 222
c.nop
li x13, -1 # SDModel boundary_value: integer boundary operand
sh1add x20, x13, x19
fmaxm.s f15, f18, f20
csrrs x19, fflags, x0
fsub.d f18, f16, f17, rup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x14, x18, 28
fmv.x.d x20, f17
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f14, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -5229957619980654120
csrrs x17, dpc, x17
sh1add.uw x19, x16, x18
fence.i
fsgnjx.d f20, f15, f16
csrrs x13, fflags, x0
sll x17, x13, x18
fli.s f20, 65536.0
csrrs x16, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x14, x14
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x15, x13, x20
fence.i
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 7(x12)
sh1add x13, x16, x17
fnmsub.s f13, f19, f17, f20, dyn
csrrs x18, fflags, x0
li x12, 2415919059
fld f17, 4(x12)
csrrs x17, fflags, x0
fcvt.l.s x19, f18, dyn
csrrs x15, fflags, x0
fmax.d f19, f15, f15
csrrs x17, fflags, x0
c.nop
c.nop
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f20, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x9, 2415919038
lb x19, 8(x9)
li x10, 2415919032
amoxor.w.aqrl x19, x13, (x10)
sext.h x16, x19
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x15, x15, 30
flt.d x20, f16, f17
csrrs x15, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x14, x19, x15
fdiv.s f18, f14, f13, dyn
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x19, x16, 24
c.sub x13, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 12(x9)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x20, x18, (x11)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x14, x15, x18
binv x14, x16, x13
li x12, 2415919072
sw x16, 2(x12)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x17, x15, (x9)
c.addi16sp sp, 16
bseti x20, x19, 61
fcvt.wu.d x19, f17, rmm
csrrs x16, fflags, x0
c.and x15, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
binvi x20, x19, 15
flt.d x18, f15, f19
csrrs x19, fflags, x0
li x11, 2415919032
amomaxu.w.aqrl x15, x13, (x11)
bset x16, x18, x19
csrrwi x18, dscratch1, 16
li x10, 2415919043
sd x18, 11(x10)
li x12, 2415919041
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x19, x18, (x12)
fcvt.s.lu f16, x20, rmm
csrrs x14, fflags, x0
fcvt.s.wu f20, x15, rne
csrrs x18, fflags, x0
fnmadd.s f20, f20, f16, f20, dyn
csrrs x16, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 16(x10)
fcvt.s.lu f15, x15, rup
csrrs x16, fflags, x0
maxu x14, x16, x16
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x17, x14, x15
c.addiw x20, -18
fcvtmod.w.d x20, f15, rtz
csrrs x20, fflags, x0
fsgnj.s f18, f13, f13
csrrs x13, fflags, x0
fclass.s x14, f18
csrrs x20, fflags, x0
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 14(x10)
li x13, -1 # SDModel boundary_value: integer boundary operand
slt x18, x13, x14
li x10, 2415919052
amoadd.d x19, x13, (x10)
fclass.d x18, f15
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
srl x15, x19, x16
li x10, 2415919069
amomax.w.rl x18, x20, (x10)
li x11, 2415919066
c.lw x14, 0(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f14, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.l.s x20, f19, rdn
csrrs x14, fflags, x0
fmv.w.x f13, x14
csrrs x15, fflags, x0
li x10, 2415919039
lwu x20, 8(x10)
fcvt.s.d f17, f13, rmm
csrrs x18, fflags, x0
fleq.s x17, f19, f13
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f18, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sra x16, x18, x13
li x18, 1 # SDModel boundary_value: integer boundary operand
sra x20, x18, x13
li x12, 2415919050
lh x14, 8(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
or x14, x19, x16
mulw x17, x14, x20
add x16, x18, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fcvt.s.l f15, x16, rup
csrrs x15, fflags, x0
li x8, 2415919037
lh x14, 12(x8)
sub x13, x15, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f15, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clzw x18, x14
fsub.d f18, f18, f16, rtz
csrrs x19, fflags, x0
fmin.s f14, f14, f19
csrrs x14, fflags, x0
fmsub.d f19, f15, f19, f14, rne
csrrs x20, fflags, x0
csrrwi x13, frm, 16
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x8)
orc.b x16, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f16, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.d x14, f15, f18
csrrs x20, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x17, x19
addi x14, x19, -600
li x17, 1 # SDModel boundary_value: integer boundary operand
c.addi x17, 24
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x13, x14, x20
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x14, x16, x13
cpop x19, x17
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x18, x14
c.mv x15, x14
fmaxm.d f19, f15, f16
csrrs x13, fflags, x0
li x17, 4
csrrs x20, frm, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 725912324 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3355263726 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f13, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x19, x14, x18
binv x20, x17, x19
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
fadd.d f18, f14, f14, rtz
csrrs x14, fflags, x0
fence.i
fmul.d f18, f14, f14, dyn
csrrs x14, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
fence.i
xor x20, x18, x14
fsqrt.s f15, f16, dyn
csrrs x18, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x17, x16, x17
li x12, 2415919040
amomax.d.rl x17, x16, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f16, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fnmsub.s f16, f17, f16, f15, rdn
csrrs x20, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x17, rmm
csrrs x17, fflags, x0
fdiv.d f15, f13, f19, rup
csrrs x15, fflags, x0
feq.s x15, f19, f15
csrrs x20, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
clz x18, x19
li x14, 1 # SDModel boundary_value: integer boundary operand
maxu x16, x14, x13
li x12, 2415919037
fsd f15, 0(x12)
csrrs x16, fflags, x0
fcvt.d.w f14, x20
csrrs x14, fflags, x0
mul x13, x15, x17
slt x18, x18, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f19, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919034
amomax.d.aqrl x17, x18, (x8)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x19, x14
slli x16, x16, 24
fltq.s x19, f18, f19
csrrs x17, fflags, x0
fli.d f14, 0.5
csrrs x19, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f15, f14, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f20, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
zext.h x16, x17
fli.d f15, 128.0
csrrs x15, fflags, x0
fnmsub.s f16, f15, f15, f13, dyn
csrrs x13, fflags, x0
fnmsub.s f20, f18, f13, f17, dyn
csrrs x13, fflags, x0
c.subw x15, x15
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x19, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f20, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.nop
li x11, 2415919043
fsd f17, 10(x11)
csrrs x15, fflags, x0
cpopw x14, x17
li x13, -1 # SDModel boundary_value: integer boundary operand
sh3add x20, x13, x16
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x13, x16, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f17, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919064
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x17, x13, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919036
amoswap.w.rl x20, x14, (x9)
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 1(x12)
fcvt.s.d f19, f20, rtz
csrrs x19, fflags, x0
fence o, iow
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f14, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919063
c.sw x15, 4(x9)
cpopw x18, x13
fmv.x.d x15, f18
csrrs x14, fflags, x0
fence.i
li x19, 1 # SDModel boundary_value: integer boundary operand
srli x17, x19, 40
li x2, 2415919041
c.swsp x17, 4(sp)
fli.s f13, 2.0
csrrs x13, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
ori x14, x13, 885
li x20, 0 # SDModel boundary_value: integer boundary operand
binvi x13, x20, 49
fmin.d f13, f14, f17
csrrs x13, fflags, x0
li x11, 2415919041
amoand.w x18, x20, (x11)
sraiw x16, x19, 10
add x19, x19, x19
c.xor x14, x15
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d x15, x17, (x9)
li x12, 2415919057
sb x16, 8(x12)
fence.i
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x16
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218886985294833697 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f13, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
and x13, x15, x17
orc.b x13, x19
froundnx.d f13, f15, rne
csrrs x19, fflags, x0
bset x20, x20, x13
fmin.s f20, f15, f18
csrrs x15, fflags, x0
or x17, x19, x20
fcvt.w.d x19, f14, rdn
csrrs x16, fflags, x0
li x2, 2415919034
c.sdsp x14, 8(sp)
li x2, 2415919067
c.sdsp x14, 8(sp)
c.mv x17, x14
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x15, x17
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x20, x15, (x10)
li x16, -1 # SDModel boundary_value: integer boundary operand
slliw x18, x16, 29
li x9, 2415919066
flw f17, 14(x9)
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x19, x15, (x12)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x13, x20, -209
c.addi16sp sp, 16
li x12, 2415919044
amoor.d x16, x18, (x12)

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