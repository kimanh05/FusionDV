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
li x13, 0x7f4433f174876051
li x14, 0x98d373d7de7a07ae
li x15, 0x6082179e7201ba45
li x16, 0x8952d3d2313de465
li x17, 0x1660d3fcef3bc4c0
li x18, 0x6303119c39a4dcc2
li x19, 0x668f94e39bbc52ab
li x20, 0x9dbe6c75b190db04
li x8, 0x4f2567049b52d1b4
fmv.d.x f13, x8
li x8, 0xacd817d1512b64b4
fmv.d.x f14, x8
li x8, 0x2ce628c17c732ae8
fmv.d.x f15, x8
li x8, 0xb9c0dd1af1e7b427
fmv.d.x f16, x8
li x8, 0x70425c7f964db299
fmv.d.x f17, x8
li x8, 0x7d9ca7836ba2be89
fmv.d.x f18, x8
li x8, 0x50459e268d03b8c2
fmv.d.x f19, x8
li x8, 0xc15e7015917829dc
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xef78b3e0b0d53fc1
sd x10, 0(x9)
li x10, 0xbae5d7ab285fb2ef
sd x10, 8(x9)
li x10, 0x189f4405f06acd02
sd x10, 16(x9)
li x10, 0xd976018522b65a
sd x10, 24(x9)
li x10, 0x53f7f1efe9741806
sd x10, 32(x9)
li x10, 0x9e49579bb2aa8867
sd x10, 40(x9)
li x10, 0x3b8f5af3ff68292c
sd x10, 48(x9)
li x10, 0xb07646bea2485f1b
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
bset x20, x14, x19
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x17, rup
csrrs x15, fflags, x0
fmaxm.d f14, f13, f15
csrrs x18, fflags, x0
fsgnjn.s f15, f17, f19
csrrs x15, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x14, x15, x16
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 13(x8)
ori x13, x20, 410
fcvt.d.l f20, x13, dyn
csrrs x20, fflags, x0
fence.tso
li x20, -1 # SDModel boundary_value: integer boundary operand
bexti x18, x20, 39
slt x17, x13, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f14, f15, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.rl x14, x15, (x9)
li x10, 2415919037
amomin.w x15, x15, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f13, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
srliw x14, x17, 8
fence.i
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x20, x17, 58
fcvt.d.w f14, x19
csrrs x14, fflags, x0
fsqrt.s f20, f13, rdn
csrrs x15, fflags, x0
addw x13, x18, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f16, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x13, x14
ctz x14, x18
fround.d f19, f19, dyn
csrrs x19, fflags, x0
fcvt.s.wu f14, x14, rne
csrrs x15, fflags, x0
cpopw x14, x15
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 2(x9)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x14
csrrs x14, fflags, x0
fsub.s f18, f18, f16, dyn
csrrs x20, fflags, x0
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f18, 6(x11)
csrrs x15, fflags, x0
c.ebreak
sltu x16, x17, x19
li x17, 1 # SDModel boundary_value: integer boundary operand
bclr x13, x17, x18
fcvt.wu.d x19, f13, dyn
csrrs x19, fflags, x0
fmul.s f13, f18, f13, rup
csrrs x19, fflags, x0
srai x18, x18, 38
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bset x14, x19, x15
binv x14, x14, x13
li x13, 1 # SDModel boundary_value: integer boundary operand
clzw x19, x13
li x8, 2415919066
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x16, x18, (x8)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x18, x15, 41
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x18, x20
li x11, 2415919052
c.lw x14, 12(x11)
binvi x20, x18, 39
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 11(x11)
li x20, 0 # SDModel boundary_value: integer boundary operand
srliw x18, x20, 16
divuw x13, x19, x15
c.subw x15, x14
li x8, 2415919069
fsd f14, 16(x8)
csrrs x19, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mul x20, x19, x19
c.ebreak
fcvt.l.s x16, f19, dyn
csrrs x16, fflags, x0
fmaxm.s f19, f18, f17
csrrs x15, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x20, x16, x17
slli x13, x20, 46
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 12(sp)
li x2, 2415919047
c.lwsp x13, 16(sp)
fcvt.lu.s x14, f18, dyn
csrrs x17, fflags, x0
lui x19, 921600
rem x13, x20, x17
fli.d f17, min
csrrs x18, fflags, x0
fence.i
li x19, -1 # SDModel boundary_value: integer boundary operand
c.add x16, x19
feq.d x15, f20, f18
csrrs x20, fflags, x0
srli x16, x18, 5
fence.i
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
add x17, x18, x17
fsgnjn.d f13, f16, f18
csrrs x15, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x15, 8(sp)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f19, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fround.s f14, f17, rmm
csrrs x18, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpop x14, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
add.uw x17, x20, x19
li x12, 2415919063
amoor.d x20, x16, (x12)
c.li x17, -20
fsub.d f17, f17, f20, rmm
csrrs x17, fflags, x0
sh3add x18, x16, x16
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.rl x17, x19, (x11)
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 14(x12)
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x13, 29
li x9, 2415919038
amoand.w.aqrl x18, x15, (x9)
li x9, 2415919050
lbu x15, 5(x9)
c.and x14, x14
c.add x17, x14
lui x18, 352256
li x14, 1 # SDModel boundary_value: integer boundary operand
c.andi x14, 13
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x15, rdn
csrrs x20, fflags, x0
fmv.w.x f20, x13
csrrs x20, fflags, x0
sh2add.uw x19, x19, x18
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x14, x20, (x8)
fclass.d x13, f17
csrrs x15, fflags, x0
addw x20, x14, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f13, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.tso
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x13, x15
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
addw x17, x20, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f20, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.d.l f19, x14, rmm
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x17, x20, x14
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srl x20, x20, x13
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x16, x18, 17
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f13, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 26
csrrs x17, fflags, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f20, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
binv x14, x18, x16
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x13
csrrs x14, fflags, x0
csrrwi x15, time, 13
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x18, x19, 9
fmsub.s f17, f15, f13, f15, rne
csrrs x14, fflags, x0
fadd.s f19, f20, f19, dyn
csrrs x19, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x13, x14
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x13, 8(sp)
fcvt.s.lu f20, x19, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1501071555514509397 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 7626260552910189653 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f20, f19, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x13, 20
li x2, 2415919063
c.swsp x13, 0(sp)
slt x18, x13, x20
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x15, x16, (x12)
li x10, 2415919070
c.sd x15, 0(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f18, f20, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 4(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f20, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919059
amoadd.w.rl x13, x13, (x12)
fli.s f20, 0.75
csrrs x17, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x13, x16, x20
clz x18, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f17, f20, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.d x15, f17, f19
csrrs x18, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x20, x19
li x10, 2415919034
sh x19, 16(x10)
li x19, 1 # SDModel boundary_value: integer boundary operand
cpopw x16, x19
fence.tso
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f19, 16(x11)
csrrs x17, fflags, x0
srai x17, x13, 18
ctzw x15, x15
li x19, -1 # SDModel boundary_value: integer boundary operand
bclri x17, x19, 52
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f19, f18, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 13(x8)
fcvt.w.s x19, f13, rmm
csrrs x15, fflags, x0
add.uw x18, x13, x13
li x9, 2415919052
sw x18, 3(x9)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x17, x18, x19
li x8, 2415919045
amomin.d.aq x14, x15, (x8)
mulhu x13, x20, x18
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x18, x13, x19
fsgnj.d f14, f19, f17
csrrs x18, fflags, x0
fnmsub.d f19, f15, f17, f18, dyn
csrrs x17, fflags, x0
sext.h x17, x20
li x8, 2415919054
amomin.d.aq x16, x15, (x8)
li x10, 2415919035
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x20, x16, (x10)
sltiu x20, x15, -1431
fcvt.w.s x15, f16, rup
csrrs x19, fflags, x0
remw x15, x17, x18
li x9, 2415919052
amoswap.d.aqrl x13, x17, (x9)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
ori x14, x17, -143
bclr x13, x18, x14
csrrci x20, frm, 12
binvi x17, x16, 51
fcvt.d.l f19, x19, dyn
csrrs x13, fflags, x0
fadd.s f19, f20, f19, dyn
csrrs x17, fflags, x0
c.xor x14, x15
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x13, x20
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x13, 45
fmv.d.x f19, x15
csrrs x14, fflags, x0
fcvt.w.d x16, f20, dyn
csrrs x20, fflags, x0
li x9, 2415919053
c.ld x13, 0(x9)
fmin.s f16, f16, f18
csrrs x17, fflags, x0
divuw x20, x20, x13
fence.i
fdiv.s f17, f19, f18, dyn
csrrs x14, fflags, x0
slti x15, x15, -1278
csrrsi x18, cycle, 4
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x17, dyn
csrrs x15, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x20, x18, 57
fence.i
li x19, -1 # SDModel boundary_value: integer boundary operand
cpop x20, x19
srlw x20, x19, x13
li x11, 2415919053
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x20, x17, (x11)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x16, rne
csrrs x20, fflags, x0
fence.i
fclass.s x20, f17
csrrs x15, fflags, x0
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x16, 10(x8)
li x12, 2415919053
lbu x16, 14(x12)
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 16(x11)
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 8(x11)
li x14, -1 # SDModel boundary_value: integer boundary operand
sh3add x16, x14, x18
fleq.d x16, f20, f15
csrrs x20, fflags, x0
froundnx.d f14, f18, rmm
csrrs x16, fflags, x0
fence.i
flt.s x16, f19, f15
csrrs x19, fflags, x0
feq.d x13, f18, f20
csrrs x17, fflags, x0
bset x14, x19, x16
li x8, 2415919048
amoand.d.rl x20, x13, (x8)
srli x16, x16, 14
srliw x19, x13, 18
fnmsub.d f14, f18, f18, f13, rup
csrrs x16, fflags, x0
clzw x17, x20
li x9, 2415919036
lb x17, 8(x9)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x18, x15, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f19, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919061
amomax.w.aq x20, x15, (x11)
li x18, 0 # SDModel boundary_value: integer boundary operand
bset x13, x18, x20
slti x13, x19, -721
feq.d x14, f13, f20
csrrs x17, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x20, x18, x20
c.or x15, x15
li x17, -1 # SDModel boundary_value: integer boundary operand
subw x18, x17, x15
li x8, 2415919035
amoadd.w x16, x16, (x8)
li x13, -1 # SDModel boundary_value: integer boundary operand
binv x16, x13, x18
fltq.d x15, f14, f16
csrrs x16, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f20, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
min x14, x19, x15
mulhsu x17, x14, x15
c.addiw x16, 25
fsgnjx.s f18, f13, f15
csrrs x18, fflags, x0
sh1add.uw x19, x14, x16
c.li x20, 31
li x19, -9223372036854775780
li x19, 0 # SDModel boundary_value: integer boundary operand
csrrc x14, mcause, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f13, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x13, rne
csrrs x18, fflags, x0
fmsub.d f17, f20, f17, f16, dyn
csrrs x15, fflags, x0
ctz x20, x18
binvi x15, x14, 8
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x17, x18, (x10)
fence.i
c.addw x15, x15
li x18, 0 # SDModel boundary_value: integer boundary operand
sll x20, x18, x14
li x20, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x20, x20
fence iorw, orw
fcvt.wu.s x15, f13, rtz
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f19, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulw x13, x18, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f15, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x19, x17, x13
li x18, 0 # SDModel boundary_value: integer boundary operand
c.add x19, x18
li x16, 0 # SDModel boundary_value: integer boundary operand
slliw x17, x16, 25
bexti x17, x15, 43
fclass.s x20, f17
csrrs x16, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x14, x20, 41
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x18, -32
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f15, f14, f16, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
cpopw x14, x13
c.slli x18, 50
fence.i
addw x19, x18, x18
sh2add.uw x16, x16, x20
fminm.d f16, f16, f17
csrrs x19, fflags, x0
mulhsu x20, x13, x13
li x10, 2415919043
amoor.w.aqrl x16, x14, (x10)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x16, x16, x14
mulhu x17, x19, x15
c.or x13, x15
clzw x15, x18
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 10(x9)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x20, x16, x13
fence.i
fround.s f14, f14, dyn
csrrs x15, fflags, x0
c.mv x13, x14
fcvt.s.d f20, f20, rdn
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
mulh x20, x15, x16
sh1add x18, x18, x18
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f17, 9(x8)
csrrs x16, fflags, x0
fmadd.s f20, f20, f15, f13, rdn
csrrs x14, fflags, x0
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x13, 13(x12)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x19, x16, 1611
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x19, x15, x17
li x12, 2415919062
amoswap.w.rl x14, x18, (x12)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1720833634 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 579359807 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f16, f14, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x13, 27
minu x19, x20, x16
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 10(x11)
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x19, 15(x12)
fround.d f13, f16, dyn
csrrs x20, fflags, x0
slli.uw x20, x15, 24
li x10, 2415919061
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x15, x15, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
maxu x15, x16, x20
fsgnj.s f19, f19, f19
csrrs x14, fflags, x0
li x11, 2415919067
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x15, x14, (x11)
remw x20, x17, x16
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bset x19, x19, x18
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
minu x14, x19, x15
slli x16, x17, 16
li x18, -1 # SDModel boundary_value: integer boundary operand
zext.h x19, x18
fcvt.l.d x18, f16, rtz
csrrs x20, fflags, x0
fsub.s f18, f13, f16, dyn
csrrs x17, fflags, x0
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f16, 11(x8)
csrrs x16, fflags, x0
sext.b x17, x20
mulh x19, x18, x20
sh3add x13, x14, x19
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x19, x18
mulw x17, x13, x20
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x17, 3(x9)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f14, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fdiv.s f19, f17, f15, rdn
csrrs x18, fflags, x0
fmadd.s f17, f13, f16, f13, dyn
csrrs x17, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x15, x18, x20
csrrwi x14, cycle, 7
li x12, 2415919038
lwu x15, 6(x12)
fmul.s f13, f14, f15, dyn
csrrs x16, fflags, x0
li x9, 2415919062
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x20, x17, (x9)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4307761603503952722 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -8116094353254863226 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f13, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
ctz x15, x14
fence.i
fmadd.d f13, f20, f19, f19, dyn
csrrs x15, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x16, dyn
csrrs x13, fflags, x0
c.sub x14, x15
li x14, 0 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
fround.d f20, f13, dyn
csrrs x18, fflags, x0
li x9, 2415919070
fld f17, 10(x9)
csrrs x13, fflags, x0
divw x19, x15, x17
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slti x14, x14, 1773
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f17, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
froundnx.s f15, f13, rtz
csrrs x19, fflags, x0
fle.d x13, f13, f16
csrrs x13, fflags, x0
fcvt.l.d x14, f19, dyn
csrrs x18, fflags, x0
fmax.s f18, f17, f20
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f13, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919039
amoswap.w.aq x20, x19, (x11)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x16, 49
fminm.s f13, f15, f19
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f15, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f15, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
max x16, x19, x13
li x10, 2415919047
li x13, 0 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x13, x19, (x10)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x11)
fminm.s f18, f15, f13
csrrs x19, fflags, x0
rem x16, x17, x20
fround.d f14, f17, rmm
csrrs x18, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
slli.uw x20, x14, 45
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f16, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f19, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fltq.d x17, f15, f16
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f17, f15, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
sh1add.uw x16, x13, x13
c.li x14, -3
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x18, x17, x17
fcvt.wu.d x20, f15, rup
csrrs x14, fflags, x0
fsgnjx.s f13, f15, f16
csrrs x19, fflags, x0
slli x20, x19, 39
c.addi x16, -5
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
min x20, x15, x15
fclass.s x17, f20
csrrs x17, fflags, x0
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f18, 11(x11)
csrrs x16, fflags, x0
cpop x14, x16
fminm.s f20, f20, f17
csrrs x20, fflags, x0
li x12, 2415919052
amomax.d.rl x18, x20, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 523893366164325870 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f15, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.d.wu f17, x20
csrrs x20, fflags, x0
fmadd.d f16, f14, f17, f18, dyn
csrrs x13, fflags, x0
li x9, 2415919035
amoor.d.rl x14, x19, (x9)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
min x18, x15, x18
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x15, x15, x19
fcvt.w.s x20, f18, rtz
csrrs x18, fflags, x0
sltiu x13, x16, -945
fdiv.s f16, f20, f18, rmm
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x18, x15, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
srai x17, x20, 18
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x19, 48
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.aq x13, x14, (x8)
fnmsub.d f15, f20, f16, f15, rup
csrrs x19, fflags, x0
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 7(x12)
lui x14, 503808
fsgnjx.s f20, f20, f13
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x15, x19, (x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f14, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919054
lw x15, 1(x12)
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 16(x10)
csrrs x15, fflags, x0
fleq.s x16, f13, f20
csrrs x13, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f13, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x18, 0(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f18, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
sraiw x18, x18, 11
fltq.s x15, f16, f14
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
ori x15, x16, -93
fcvt.lu.s x20, f19, rup
csrrs x20, fflags, x0
li x10, 2415919035
amominu.w x19, x20, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f20, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.aq x16, x19, (x12)
li x2, 2415919046
c.sdsp x15, 0(sp)
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x16, x20
zext.h x18, x15
fclass.s x15, f14
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f18, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x13, x13, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x18, x17, (x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f17, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f14, f13, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fnmsub.d f15, f13, f14, f13, rne
csrrs x17, fflags, x0
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f14, 14(x12)
csrrs x18, fflags, x0
froundnx.s f13, f18, dyn
csrrs x14, fflags, x0
fmsub.d f17, f17, f15, f13, rtz
csrrs x19, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x18, x13, (x10)
fmaxm.d f14, f13, f14
csrrs x18, fflags, x0
fence.i
c.subw x14, x13
fmin.d f20, f15, f18
csrrs x18, fflags, x0
bseti x18, x16, 4
li x12, 2415919060
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x15, x16, (x12)
li x10, 2415919064
lwu x13, 16(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f13, f18, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.addw x14, x13
fence.i
fence.tso
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x20, x17
subw x18, x17, x20
fcvtmod.w.d x14, f19, rtz
csrrs x19, fflags, x0
fcvt.l.s x20, f13, dyn
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
cpopw x15, x20
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f14, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
ori x20, x18, 244
fmaxm.d f19, f15, f17
csrrs x14, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
bclr x14, x20, x17
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x19, x17, x19
c.srli x14, 39
remuw x18, x15, x18
remu x14, x17, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f16, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fnmadd.s f15, f19, f20, f19, dyn
csrrs x19, fflags, x0
fmaxm.s f20, f13, f14
csrrs x14, fflags, x0
li x11, 2415919069
amomaxu.w.aq x17, x15, (x11)
fcvt.d.lu f13, x15, rtz
csrrs x17, fflags, x0
feq.s x15, f14, f15
csrrs x20, fflags, x0
li x9, 2415919041
amomin.w.aq x17, x19, (x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f13, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
addiw x18, x18, 560
c.and x15, x14
clz x16, x15
binvi x16, x16, 13
c.li x16, -23
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x16, x15, 1190
li x8, 2415919050
lwu x15, 12(x8)
clzw x16, x14
fence.i
fmv.w.x f18, x19
csrrs x16, fflags, x0
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x18, x19
bseti x16, x20, 53
fmsub.d f20, f15, f13, f18, rne
csrrs x15, fflags, x0
li x8, 2415919034
amoswap.w.aq x19, x20, (x8)
fleq.d x15, f13, f17
csrrs x19, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x18, x19, x15
fclass.d x13, f13
csrrs x17, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x19, x16, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f19, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f13, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919036
amoxor.d.aq x13, x14, (x8)
fsqrt.s f18, f16, dyn
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x19, dyn
csrrs x14, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x18, x19, x20
c.subw x15, x15
li x12, 2415919072
lw x17, 13(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f14, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 5(x10)
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 7(x11)
fcvt.lu.d x14, f15, rtz
csrrs x16, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
ctzw x14, x17
fnmadd.d f16, f15, f14, f18, dyn
csrrs x20, fflags, x0
ctzw x20, x20
c.ebreak
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x14, x17, (x9)
div x20, x13, x14
fli.s f15, -1.0
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f13, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
bclr x16, x15, x19
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 4(x11)
fcvt.wu.s x19, f18, rne
csrrs x18, fflags, x0
c.lui x15, 0xffffc
li x12, 2415919040
amoswap.d.aq x13, x18, (x12)
c.xor x13, x15
addiw x16, x19, -983
fmul.s f15, f20, f18, rdn
csrrs x15, fflags, x0
fmadd.d f17, f14, f18, f16, dyn
csrrs x14, fflags, x0
mulh x15, x13, x17
c.nop
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x14, x15, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f20, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x16, x17, (x8)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x19, -24
li x8, 2415919047
lh x17, 8(x8)
mulw x17, x15, x13
froundnx.s f14, f14, rne
csrrs x18, fflags, x0
flt.s x15, f20, f14
csrrs x20, fflags, x0
fltq.d x14, f17, f16
csrrs x13, fflags, x0
fsqrt.s f20, f20, rne
csrrs x14, fflags, x0
srlw x14, x16, x19
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x19, x17, x19
li x9, 2415919063
c.ld x13, 16(x9)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x19, x15, x15
li x9, 2415919065
fld f18, 7(x9)
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f19, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919062
lb x20, 13(x10)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x20, -6616955105060215079
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrw x16, cycle, x20
froundnx.s f18, f20, rtz
csrrs x15, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x14, x16, x16
c.lui x17, 0x12
maxu x16, x18, x14
li x14, 1 # SDModel boundary_value: integer boundary operand
c.and x13, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x18, x15, 23
li x8, 2415919071
amomax.d.aqrl x15, x19, (x8)
li x19, -1 # SDModel boundary_value: integer boundary operand
maxu x19, x19, x19
li x17, 1 # SDModel boundary_value: integer boundary operand
c.addiw x17, 26
fmax.d f18, f17, f17
csrrs x14, fflags, x0
li x9, 2415919058
amomaxu.w x18, x14, (x9)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x17, x16, (x11)
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x18, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f14, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fclass.d x13, f19
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x14, x14, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fli.s f13, 2.5
csrrs x17, fflags, x0
mulh x14, x19, x18
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 13(x9)
csrrs x20, fflags, x0
fence iw, or
cpop x15, x16
rem x20, x14, x19
li x10, 2415919068
flw f20, 2(x10)
csrrs x15, fflags, x0
li x8, 2415919033
amoswap.d.aqrl x17, x20, (x8)
fence.i
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x15, x20, x18
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 12(x12)
csrrs x19, fflags, x0
lui x16, 565248
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x15, x14
remw x19, x19, x13
fence.i
sext.b x20, x19
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x18, x15, 20
li x20, -1 # SDModel boundary_value: integer boundary operand
slliw x16, x20, 12
fli.d f18, 0.375
csrrs x15, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x14, x16, 1615
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 1(x11)
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x14, 15
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x17, x15
c.addi x20, 15
sra x20, x18, x19
fsgnjx.d f16, f14, f18
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x13, x19, x13
fmv.x.d x17, f17
csrrs x14, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
srai x18, x15, 28
fnmsub.s f18, f14, f19, f20, rne
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x15, dyn
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f18, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x16, x20, x19
fle.d x20, f13, f16
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f16, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsub.s f15, f17, f18, dyn
csrrs x17, fflags, x0
fmv.w.x f16, x15
csrrs x18, fflags, x0
lui x20, 925696
fence.i
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x20, 16(sp)
c.or x13, x15
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x16, x18, -960
c.sub x14, x14
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x17, dyn
csrrs x19, fflags, x0
srli x18, x16, 21
li x12, 2415919049
amoswap.d x17, x16, (x12)
fsqrt.s f20, f13, dyn
csrrs x18, fflags, x0
li x8, 2415919072
amomax.d.aqrl x13, x14, (x8)
sllw x18, x18, x14
clz x15, x13
li x12, 2415919053
amoadd.d.aq x17, x18, (x12)
li x11, 2415919066
c.lw x15, 4(x11)
li x17, 1 # SDModel boundary_value: integer boundary operand
and x19, x17, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
remw x18, x17, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f20, f19, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
sh1add x14, x16, x18
li x11, 2415919057
lwu x18, 7(x11)
fmaxm.d f16, f19, f19
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f14, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
flt.s x17, f13, f18
csrrs x17, fflags, x0
fsgnjn.d f19, f18, f18
csrrs x19, fflags, x0
c.lui x17, 0x11
divw x18, x13, x14
fmadd.s f13, f15, f13, f20, rne
csrrs x20, fflags, x0
li x8, 2415919059
li x20, -1 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x20, x19, (x8)
addw x20, x13, x17
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x13, x14
li x20, -1 # SDModel boundary_value: integer boundary operand
slliw x17, x20, 14
fmv.d.x f19, x18
csrrs x14, fflags, x0
add.uw x16, x15, x15
li x19, 1124800772
csrrs x13, dcsr, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 16(x10)
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x14, 1(x9)
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 4(x10)
csrrs x13, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
slt x14, x20, x13
li x10, 2415919066
amoor.w x15, x19, (x10)
subw x18, x18, x15
fleq.s x13, f17, f19
csrrs x16, fflags, x0
c.addiw x13, -26
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x14, x13, (x9)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x17, x18, (x8)
fence io, iow
li x13, 0 # SDModel boundary_value: integer boundary operand
slti x20, x13, -1718
mulw x20, x19, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f15, f16, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.d.l f15, x20, rmm
csrrs x17, fflags, x0
fleq.d x16, f15, f13
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f15, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x18, x19
c.lui x16, 0xffff2
fsgnjx.s f15, f14, f15
csrrs x18, fflags, x0
li x11, 2415919067
amoswap.w.aq x13, x16, (x11)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x14
csrrs x20, fflags, x0
fence irw, iorw
c.slli x14, 11
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x18, 0(x10)
fence.i
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
fmaxm.d f20, f15, f16
csrrs x16, fflags, x0
fcvt.s.w f14, x15, rdn
csrrs x14, fflags, x0
add.uw x15, x19, x18
srai x18, x18, 8
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x18, x18, x20
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x19
csrrs x20, fflags, x0
mulhu x20, x13, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x20, x19, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
sll x15, x14, x13
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x13, x13
fmv.x.d x18, f15
csrrs x15, fflags, x0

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