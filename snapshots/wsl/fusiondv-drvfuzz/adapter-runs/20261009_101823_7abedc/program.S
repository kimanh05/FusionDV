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
li x13, 0x4cce5aba1b2aabe0
li x14, 0x10bf74aaa83a82d5
li x15, 0x2d3be55658b71c39
li x16, 0xe97b6dd1b874e818
li x17, 0xd8f17483f3da751
li x18, 0x97c4bc81dd71f269
li x19, 0x6c4805a483b178d7
li x20, 0x5b30e5596b428d5e
li x8, 0xf582704d167da6d
fmv.d.x f13, x8
li x8, 0x62c094808f3baae9
fmv.d.x f14, x8
li x8, 0xc726ab86ff094936
fmv.d.x f15, x8
li x8, 0x5b16d5c5784e6060
fmv.d.x f16, x8
li x8, 0xcddd62a95531bacf
fmv.d.x f17, x8
li x8, 0x5b5cb045ba47979c
fmv.d.x f18, x8
li x8, 0x8744e62df7d44ad6
fmv.d.x f19, x8
li x8, 0x50b53a036c34763b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x80649b9cf57acf74
sd x10, 0(x9)
li x10, 0x30946349bd658975
sd x10, 8(x9)
li x10, 0xb4ecbaa6022ea750
sd x10, 16(x9)
li x10, 0x43d0a9917969b72c
sd x10, 24(x9)
li x10, 0x528c62c1c293b06f
sd x10, 32(x9)
li x10, 0x9b545fd0dc337562
sd x10, 40(x9)
li x10, 0xdd5734a0b1b76f4f
sd x10, 48(x9)
li x10, 0x9171f3ee5fc21110
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x9, 2415919044
c.sw x13, 0(x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f20, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
subw x19, x16, x19
andi x14, x20, 1561
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x16, x14, x18
fadd.s f14, f18, f18, rne
csrrs x20, fflags, x0
c.ebreak
li x16, -1 # SDModel boundary_value: integer boundary operand
sllw x14, x16, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f18, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
div x16, x18, x20
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x14, 4(x11)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x17, x13, x18
li x12, 2415919059
lwu x13, 15(x12)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x16, 0
csrrsi x14, instret, 18
fcvt.d.l f15, x14, dyn
csrrs x18, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x19
csrrs x20, fflags, x0
li x12, 2415919057
c.sw x13, 16(x12)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x15, x17
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x14, 0(sp)
li x11, 2415919054
c.sd x15, 8(x11)
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 3(x11)
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 16(x12)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 0(sp)
li x17, -1 # SDModel boundary_value: integer boundary operand
clz x20, x17
li x8, 2415919051
sb x14, 2(x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f15, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.d.lu f13, x19, rtz
csrrs x20, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x20, x20
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x20, x18, x18
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 13(x11)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclri x20, x20, 31
csrrsi x13, mtval, 23
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x16, x17, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f15, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f18, 3(x8)
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
minu x18, x16, x18
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f20, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fnmsub.s f18, f17, f15, f16, rne
csrrs x14, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x18, x17
li x16, 1 # SDModel boundary_value: integer boundary operand
sh3add x16, x16, x14
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f20, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919062
c.swsp x19, 0(sp)
cpopw x20, x17
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f18, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
srl x17, x13, x18
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x14, x15, x13
li x9, 2415919061
fsw f13, 10(x9)
csrrs x15, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 0(x8)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x17, x17, x19
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x13
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919058
amominu.d.rl x19, x19, (x10)
fli.d f15, 1.75
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f17, f19, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
lui x17, 835584
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f14, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x15, x15, 23
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x18, x18, 7
fmadd.s f18, f18, f18, f14, dyn
csrrs x15, fflags, x0
fleq.s x17, f15, f19
csrrs x15, fflags, x0
bclri x15, x15, 37
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x11, 2415919046
sd x15, 4(x11)
fminm.d f15, f13, f14
csrrs x17, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
srli x16, x18, 55
divuw x19, x17, x17
fence.i
srli x20, x13, 10
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 1(x8)
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 10(x10)
csrrs x17, fflags, x0
li x12, 2415919034
sh x18, 3(x12)
fcvtmod.w.d x14, f13, rtz
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f14, f17, f20, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence iorw, iow
c.and x13, x15
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x17, x13, 998
fdiv.d f16, f20, f15, rne
csrrs x18, fflags, x0
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 7(x12)
li x12, 2415919038
amominu.w.rl x18, x18, (x12)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x20, x18
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x19, x14
feq.s x17, f14, f15
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f13, f15, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sra x13, x18, x19
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x13, 8(x10)
li x9, 2415919054
sh x19, 2(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fli.d f16, 0x1.0p-4
csrrs x18, fflags, x0
li x12, 2415919050
sd x15, 7(x12)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x15, 16(sp)
li x10, 2415919051
lhu x18, 0(x10)
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 15(x8)
fmin.d f17, f19, f19
csrrs x17, fflags, x0
c.slli x13, 62
li x11, 2415919068
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x18, x18, (x11)
li x12, 2415919059
amoor.d.aq x19, x16, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f19, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmv.x.d x18, f18
csrrs x13, fflags, x0
c.li x19, -18
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x16, rtz
csrrs x20, fflags, x0
fcvt.lu.d x20, f19, dyn
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sltu x13, x13, x20
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 14(x10)
rem x16, x15, x14
li x15, 1 # SDModel boundary_value: integer boundary operand
sltiu x18, x15, -601
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x15, x20, (x11)
fleq.s x18, f16, f16
csrrs x16, fflags, x0
fence.i
fsgnjn.d f20, f14, f16
csrrs x20, fflags, x0
mulh x17, x15, x20
li x18, 1 # SDModel boundary_value: integer boundary operand
clzw x16, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f17, f19, f18, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fadd.d f20, f17, f17, rdn
csrrs x18, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
addi x19, x13, -662
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f13, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f13, f20, f19, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x18, rup
csrrs x18, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x16
csrrs x15, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x14, x16, x16
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x14, x14, x16
c.li x20, -20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f16, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fli.d f17, 0.75
csrrs x18, fflags, x0
li x10, 2415919058
lh x19, 4(x10)
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 9(x8)
csrrs x14, fflags, x0
fminm.d f15, f13, f19
csrrs x17, fflags, x0
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 5(x10)
fmv.x.w x19, f16
csrrs x18, fflags, x0
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x14, x15
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x15
csrrs x17, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.mv x13, x14
fdiv.d f14, f14, f18, dyn
csrrs x20, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x15, x20, (x12)
fence.i
sll x19, x14, x13
fleq.s x14, f15, f20
csrrs x13, fflags, x0
fli.s f13, -1.0
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f17, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
addi x13, x14, 955
fmax.s f13, f19, f14
csrrs x15, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x15, x16, (x8)
li x18, -1 # SDModel boundary_value: integer boundary operand
clzw x15, x18
c.lui x15, 0xffff5
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919060
c.lwsp x15, 8(sp)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x16, x20
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x13, x13
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 8(sp)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f16, f20, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x18, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f13, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x16, x18, -407
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f14, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x14, 45
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x13, x15, x19
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x14, 12(x9)
fence.tso
li x11, 2415919048
lwu x18, 15(x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f17, f18, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x18, x19, x13
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x13, x18, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f16, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 16(x8)
bset x16, x16, x14
fence.i
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x16, x17, x18
fence.i
li x10, 2415919071
li x15, 0 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x15, x18, (x10)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 0(x10)
fsgnj.d f18, f16, f13
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f13, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f19, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x14, x19, (x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f20, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmv.x.w x20, f16
csrrs x19, fflags, x0
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x17, 13(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f16, f15, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919067
c.sw x14, 16(x12)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f17, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x14, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f19, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 0(x8)
csrrs x16, fflags, x0
fsgnjx.d f14, f16, f16
csrrs x13, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w x18, x15, (x11)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x19, x17, x17
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
minu x14, x13, x13
fdiv.d f14, f20, f15, dyn
csrrs x19, fflags, x0
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x15, x19
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x15, x17
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x14, x16
fleq.s x20, f13, f19
csrrs x19, fflags, x0
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fleq.d x15, f13, f15
csrrs x19, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x16, 15
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x20, rne
csrrs x20, fflags, x0
ctz x15, x20
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x14, x16, (x12)
fmul.d f20, f17, f17, rup
csrrs x15, fflags, x0
fli.d f14, 3.0
csrrs x17, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f17, f18, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f13, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fltq.d x16, f13, f13
csrrs x15, fflags, x0
sh3add x19, x18, x20
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 0(sp)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
bclr x19, x15, x13
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x17, x13, (x10)
fltq.s x17, f16, f18
csrrs x18, fflags, x0
fltq.s x16, f16, f17
csrrs x15, fflags, x0
li x12, 2415919065
amomin.d.rl x20, x17, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f20, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
andi x14, x18, 1334
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 5(x9)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srli x14, 48
xori x17, x16, 1826
li x12, 2415919038
li x15, -1 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x15, x19, (x12)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x13, x18, x13
fence.i
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x20, x20, 63
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f17, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.subw x13, x14
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x17, x14
fadd.d f13, f14, f18, rmm
csrrs x20, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x14, x15, x15
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x15, x18, x18
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x16, x13
li x12, 2415919062
amoxor.w.aq x18, x14, (x12)
li x15, 1 # SDModel boundary_value: integer boundary operand
c.andi x15, 18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f14, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x19, x14
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
ori x20, x15, -261
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x11, 2415919035
li x16, 1 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x16, x15, (x11)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x19, x18, (x10)
mulw x15, x16, x16
fltq.d x17, f19, f17
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f20, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919038
lbu x15, 2(x10)
li x2, 2415919052
c.swsp x18, 12(sp)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x15, 17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f13, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
ctz x13, x15
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
srai x15, x13, 21
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x17, x15
li x18, 0 # SDModel boundary_value: integer boundary operand
srl x13, x18, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f13, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.aq x14, x19, (x11)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x17, x14, (x11)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x13, x17, x13
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x17, dyn
csrrs x15, fflags, x0
srlw x16, x15, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1649308646 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1388054415 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f16, f15, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 1(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f15, f20, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
mul x19, x13, x17
fminm.d f14, f19, f18
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x17, x20
fence.i
xori x17, x19, -174
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x13, x17
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x15, x19, (x8)
li x17, -1 # SDModel boundary_value: integer boundary operand
bseti x18, x17, 51
mulh x20, x19, x15
slli x20, x14, 48
fleq.s x16, f14, f19
csrrs x14, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x16, x19, x19
li x20, 1 # SDModel boundary_value: integer boundary operand
mulh x18, x20, x14
remu x15, x14, x19
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x17, -7
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x20, x17, x19
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x16, x13, 58
fmax.d f19, f15, f17
csrrs x16, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 0(sp)
li x17, 30
li x17, -1 # SDModel boundary_value: integer boundary operand
csrrs x17, fflags, x17
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x16, x18, x17
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x18, x15, 932
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x14, -21
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f19, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
slli.uw x19, x18, 59
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x13, x14, (x9)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f20, 0(x10)
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f18, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fround.s f14, f14, rup
csrrs x17, fflags, x0
fsub.d f13, f13, f18, dyn
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x15, 34
fence.i
fadd.d f19, f13, f19, dyn
csrrs x19, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x20, x17, 29
fnmadd.s f15, f19, f17, f17, rmm
csrrs x18, fflags, x0
li x10, 2415919063
fld f18, 0(x10)
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f18, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
ctz x19, x18
slli.uw x15, x14, 29
fsgnj.s f15, f14, f13
csrrs x16, fflags, x0
fence.i
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 0(x9)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x17, x18, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence iorw, r
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
bexti x16, x17, 24
fltq.s x13, f15, f16
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.slli x20, 40
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x19, x17, -1582
srliw x17, x13, 16
li x12, 2415919072
amomin.w.aq x20, x18, (x12)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x14, 5
li x17, 0 # SDModel boundary_value: integer boundary operand
srliw x20, x17, 10
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x17, x14, (x11)
li x20, 0 # SDModel boundary_value: integer boundary operand
sltiu x13, x20, 1551
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x18, x19
li x19, 0 # SDModel boundary_value: integer boundary operand
slliw x15, x19, 4
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x14, 24
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x19, x13
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x16, x18, 20
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 16(x10)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f16, f14, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x16, x15
fence.i
fence.i
c.li x14, -28
li x15, -1 # SDModel boundary_value: integer boundary operand
c.or x14, x15
fmv.x.w x17, f13
csrrs x15, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
andi x13, x20, -640
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x18, 12(x9)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x17, x13, (x10)
fnmadd.d f17, f19, f19, f16, rdn
csrrs x15, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x20, x14, (x8)
or x18, x15, x17
c.li x18, -9
lui x13, 126976
fltq.s x17, f14, f16
csrrs x13, fflags, x0
sll x20, x20, x13
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 7(x11)
c.lui x16, 0xfffff
div x20, x15, x13
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x20, x14, (x8)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x15, x15, 55
li x14, 0 # SDModel boundary_value: integer boundary operand
add x16, x14, x13
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x15, x14
fmax.s f17, f16, f15
csrrs x13, fflags, x0
c.or x13, x15
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fltq.d x20, f20, f16
csrrs x15, fflags, x0
fmadd.s f15, f13, f13, f20, rmm
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f15, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
bclr x13, x13, x18
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x14, rdn
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x20, x15, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f18, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
sra x20, x13, x18
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x20
csrrs x20, fflags, x0
fmadd.s f14, f14, f19, f16, rup
csrrs x20, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
cpop x20, x14
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x19, x16, x19
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sub x15, x17, x17
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x18, x19, 45
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x15, x20, 54
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f20, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x18, x20, x13
li x16, 1 # SDModel boundary_value: integer boundary operand
c.slli x16, 42
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x15, rmm
csrrs x19, fflags, x0
fence.tso
c.add x19, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f13, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
slti x18, x19, 2031
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x18, x13, (x8)
max x13, x18, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x16, x15, x15
li x19, 0 # SDModel boundary_value: integer boundary operand
bclr x17, x19, x18
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 14(x11)
fcvt.d.w f17, x20
csrrs x19, fflags, x0
fence.i
fnmsub.d f14, f13, f14, f17, rtz
csrrs x17, fflags, x0
mulh x20, x13, x15
fli.s f15, 0x1.0p-16
csrrs x19, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x16, x20, (x8)
li x14, -1 # SDModel boundary_value: integer boundary operand
max x18, x14, x13
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 4(sp)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
li x18, 0 # SDModel boundary_value: integer boundary operand
slti x16, x18, 1036
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x19, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919072
amoor.d x19, x15, (x12)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x15, 8(sp)
li x16, 135
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x18, fcsr, x16
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x13, dyn
csrrs x15, fflags, x0
maxu x15, x18, x17
li x16, -1 # SDModel boundary_value: integer boundary operand
sllw x17, x16, x16
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x17
csrrs x20, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sra x17, x18, x15
li x19, -1 # SDModel boundary_value: integer boundary operand
clzw x20, x19
fence or, io
c.add x14, x13
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x14, rup
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x13, x13, x14
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x16, rne
csrrs x20, fflags, x0
fclass.d x17, f18
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x13, x18
fltq.d x18, f19, f14
csrrs x17, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.srli x13, 47
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x16
csrrs x14, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
clzw x18, x20
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binvi x15, x17, 10
fsgnjn.s f18, f13, f13
csrrs x15, fflags, x0
fmaxm.s f19, f19, f15
csrrs x16, fflags, x0
c.li x19, -32
li x16, -1 # SDModel boundary_value: integer boundary operand
clzw x20, x16
li x12, 2415919062
amominu.d x15, x15, (x12)
fsgnjx.s f15, f13, f15
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f20, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x20, x16, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sltu x13, x17, x15
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 15(x9)
li x14, 0 # SDModel boundary_value: integer boundary operand
cpop x18, x14
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x19, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f19, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f20, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x20, x20, (x9)
fmax.d f15, f15, f14
csrrs x14, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x20, x18, (x8)
li x13, 0 # SDModel boundary_value: integer boundary operand
and x17, x13, x19
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 16(sp)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x15, x14, x18
li x8, 2415919070
amoswap.d.aq x15, x17, (x8)
addiw x15, x15, 576
fmin.s f14, f14, f13
csrrs x13, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x13
csrrs x18, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x19, x19, (x10)
fmv.w.x f19, x14
csrrs x14, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x13, rtz
csrrs x20, fflags, x0
li x8, 2415919071
sh x15, 10(x8)
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 8(x11)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mul x17, x17, x20
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x20, x18, x19
mul x17, x19, x13
fltq.s x18, f18, f20
csrrs x14, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srli x13, 57
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f17, f19, f16, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fcvt.d.w f15, x14
csrrs x16, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x20, x20
fence.i
subw x14, x20, x15
lui x17, 466944
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x16, x16, 17
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x16, x16, (x11)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x14, x19
li x15, 0 # SDModel boundary_value: integer boundary operand
binv x16, x15, x17
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sub x15, x19, x13
li x8, 2415919061
lbu x16, 5(x8)
zext.h x13, x20
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x19, x15, (x11)
li x13, 1 # SDModel boundary_value: integer boundary operand
cpop x15, x13
fence or, or
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 3888127959974962242 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f14, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmin.d f20, f17, f20
csrrs x14, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x14
csrrs x15, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f14, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f17, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x20, x15, x13
c.sub x14, x15
li x19, -1549323463242756564
csrrc x16, dpc, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fnmsub.s f14, f17, f15, f15, rmm
csrrs x14, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
bclri x17, x19, 28
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x13, x14, x16
fltq.s x13, f18, f15
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f20, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsub.s f19, f17, f17, rtz
csrrs x18, fflags, x0
fence.i
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x15, x19, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
andi x18, x18, -1153
fcvt.w.s x19, f16, rdn
csrrs x14, fflags, x0
li x15, 4205421394052993072
li x15, -1 # SDModel boundary_value: integer boundary operand
csrrc x18, mtval2, x15
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x20, 0
csrrsi x17, cycle, 5
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fli.d f18, 0.5
csrrs x20, fflags, x0
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x19, 16(x9)
li x2, 2415919046
c.sdsp x20, 16(sp)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x18, x19, (x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3866546093 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3963626329 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f13, f20, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 14(x10)
li x10, 2415919054
ld x19, 2(x10)
fnmadd.d f13, f20, f19, f19, rne
csrrs x17, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x15, x19, (x11)
li x14, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x14, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f20, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x15, 1 # SDModel boundary_value: integer boundary operand
sraiw x17, x15, 22
fli.s f20, 0x1.0p-7
csrrs x19, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
ctz x15, x19
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x14, x20
fcvt.d.w f20, x17
csrrs x18, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
mulh x13, x15, x20
li x15, 1 # SDModel boundary_value: integer boundary operand
bclr x16, x15, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
lui x19, 151552
li x2, 2415919059
c.sdsp x18, 8(sp)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x19, x15, 9
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binvi x18, x17, 40
sllw x16, x19, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x17, x19
fmax.s f14, f18, f17
csrrs x20, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x15, dyn
csrrs x18, fflags, x0
fcvt.lu.s x20, f15, dyn
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x17, x13, -1392
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x19, x20
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x15, x17, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f20, f15, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
sltu x16, x19, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f18, f20, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binv x20, x13, x16
li x20, 3
csrrw x16, frm, x20
ori x14, x13, -804
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f19, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
cpopw x19, x15
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x20, x18
li x10, 2415919062
amoadd.d.rl x14, x14, (x10)
csrrsi x13, mscratch, 30
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
or x18, x17, x17
c.srai x13, 20
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x18, x16, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f16, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
maxu x15, x13, x20
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x16, x14
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x13, x17
csrrwi x14, fcsr, 11
fnmadd.d f20, f13, f14, f15, dyn
csrrs x18, fflags, x0
flt.d x20, f14, f18
csrrs x18, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x18, x15, x18
csrrsi x20, dcsr, 22
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f16, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fnmsub.s f19, f13, f16, f19, rne
csrrs x18, fflags, x0
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 5(x10)
csrrs x13, fflags, x0
fence.i
flt.s x13, f14, f16
csrrs x19, fflags, x0
fadd.d f16, f20, f19, rup
csrrs x16, fflags, x0
fcvt.l.s x20, f17, dyn
csrrs x17, fflags, x0
sh3add.uw x16, x20, x15
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x13, x20, x20
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x14
csrrs x15, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x16, x19
fsgnjn.d f19, f14, f13
csrrs x20, fflags, x0
fmax.s f17, f20, f20
csrrs x17, fflags, x0
fsgnjx.d f16, f18, f15
csrrs x15, fflags, x0
subw x13, x17, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f17, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f20, f14, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
andi x18, x13, 1650
li x2, 2415919040
c.ldsp x16, 0(sp)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f17, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
addi x17, x20, 424
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x19, x13, x13
lui x15, 794624
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x20, dyn
csrrs x13, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x19, x17, (x11)
fle.s x18, f13, f14
csrrs x16, fflags, x0
binv x13, x20, x17
li x2, 2415919069
c.ldsp x17, 16(sp)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x16, x19, x14
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
lui x15, 147456
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f20, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
bext x18, x16, x14
fmax.s f20, f20, f18
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f18, f19, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sext.h x20, x13
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x20, x20, 57
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x14, x17, (x11)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x11, 2415919050
c.ld x14, 16(x11)
fmax.s f15, f20, f20
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f20, f14, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
zext.h x13, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f14, f13, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x18, x15
fminm.d f14, f17, f19
csrrs x15, fflags, x0
sra x14, x17, x19
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x15, x13, (x10)
addiw x14, x20, -1933
c.lui x17, 0x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919048
amoor.w.aqrl x18, x19, (x12)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w x16, x18, (x10)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x20, x17, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f17, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsqrt.s f19, f18, rne
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x20, x15, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -5886811197502069259 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4167051097035817499 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f20, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.aq x16, x19, (x8)
mul x19, x14, x14
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x13, x15, x15
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
fmadd.d f16, f13, f14, f14, dyn
csrrs x14, fflags, x0
fmadd.d f20, f13, f13, f13, dyn
csrrs x20, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x14, x19, x20
fnmadd.d f18, f18, f19, f14, dyn
csrrs x13, fflags, x0
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x19, 3(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x16, x19
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f19, 11(x11)
csrrs x15, fflags, x0
fleq.d x16, f14, f15
csrrs x20, fflags, x0
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x16, 4(sp)
c.addi16sp sp, 16
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x14, x14, (x9)
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 7(x8)
subw x18, x13, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x19, 0(sp)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x18, x13, 26
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f19, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
orc.b x17, x13
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x14, x17, x15
li x2, 2415919038
c.lwsp x20, 12(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f15, f18, f19, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x17, x19, -667
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x20, 11(x10)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x20, x14, x14
fcvt.s.lu f19, x13, rdn
csrrs x18, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x18, x16, (x11)
li x19, 0 # SDModel boundary_value: integer boundary operand
max x20, x19, x14
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x16, x18, (x8)
li x11, 2415919063
amomax.w x19, x14, (x11)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x18, x13
li x18, -1 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x18, x18
fround.s f15, f18, dyn
csrrs x18, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x15, x15
feq.s x15, f14, f13
csrrs x15, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.andi x13, -32
li x11, 2415919032
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x14, x13, (x11)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x19, x20, x18
li x8, 2415919034
lbu x15, 11(x8)
bext x13, x19, x18
fcvtmod.w.d x16, f14, rtz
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