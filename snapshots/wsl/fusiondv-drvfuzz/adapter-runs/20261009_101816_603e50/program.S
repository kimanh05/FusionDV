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
li x13, 0xd7df7904e3b0f1ba
li x14, 0xa0a5da9a2c46a008
li x15, 0x92cb4ad8eea075b7
li x16, 0xa0b6618531f050a1
li x17, 0x93c91ea39c77b587
li x18, 0x9521c86b46a52308
li x19, 0x42ae616eba7533cd
li x20, 0x9136c1895d6ab938
li x8, 0x6635eb1d7aeba0b4
fmv.d.x f13, x8
li x8, 0x4a1efc0765aaa780
fmv.d.x f14, x8
li x8, 0x5aa842fe4e7345f2
fmv.d.x f15, x8
li x8, 0xd8073c036da4fbdf
fmv.d.x f16, x8
li x8, 0xc3a60387fdc6fdac
fmv.d.x f17, x8
li x8, 0xee535eb867c7921e
fmv.d.x f18, x8
li x8, 0xa0c134921109283d
fmv.d.x f19, x8
li x8, 0xb8d7554c8f25e97e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4b9f78b6c99f5dd6
sd x10, 0(x9)
li x10, 0xe7aedba85d66a007
sd x10, 8(x9)
li x10, 0xb28c5a50be952e1
sd x10, 16(x9)
li x10, 0xbd74248996bc41ba
sd x10, 24(x9)
li x10, 0x676e07078d99b00a
sd x10, 32(x9)
li x10, 0x54fc16ccee930a59
sd x10, 40(x9)
li x10, 0xd14f7d9586315cf8
sd x10, 48(x9)
li x10, 0xa8459dcdd66457a1
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x18, x13, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f17, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f13, f17, f16, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x13, x16, x14
c.lui x20, 0x1a
fnmsub.s f19, f16, f16, f14, dyn
csrrs x18, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
bseti x15, x18, 63
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x19, x19, x14
li x15, 0 # SDModel boundary_value: integer boundary operand
bseti x13, x15, 25
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f17, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x13, x14, (x10)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x20, x13, (x10)
li x19, 0 # SDModel boundary_value: integer boundary operand
mul x20, x19, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 1611415496473946600
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x20, mtval2, x19
fence rw, iow
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x16, x15, 1360
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f16, 9(x12)
csrrs x20, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x17, x17, 1530
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrwi x18, fcsr, 1
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x16, x13
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f17, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 16(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f19, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fltq.d x17, f14, f19
csrrs x15, fflags, x0
fli.d f13, 2.5
csrrs x20, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x14, x14, (x9)
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 12(sp)
c.lui x14, 0x1b
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f17, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x13, x14, x14
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x8)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x17, x20
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x14, x19, (x9)
li x8, 2415919044
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x15, x13, (x8)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.aq x17, x14, (x11)
li x13, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x13, x20
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sra x17, x18, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f17, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f15, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x15, x15, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f17, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fnmsub.d f17, f14, f14, f13, rdn
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f19, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
sext.h x18, x14
li x19, -1 # SDModel boundary_value: integer boundary operand
sext.h x17, x19
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x16, x14, x17
li x18, 0 # SDModel boundary_value: integer boundary operand
bclri x18, x18, 25
fminm.d f14, f17, f19
csrrs x13, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
bclri x14, x15, 18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f20, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f16, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
bclri x14, x19, 48
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 12(x10)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x15, x15, x13
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
minu x17, x19, x15
li x13, -1 # SDModel boundary_value: integer boundary operand
addw x19, x13, x20
li x13, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x13, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f16, f15, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sraiw x14, x13, 16
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srai x20, x16, 42
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f18, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f16, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
sub x17, x18, x15
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
srli x16, x13, 57
fmaxm.s f17, f16, f16
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f20, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x19, x18, (x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f16, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x15, x13, (x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f13, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 15(x10)
csrrs x17, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x14, x19, -632
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x14
csrrs x20, fflags, x0
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 12(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f15, f13, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f18, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x14, x14
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f14, f19, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f17, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsgnj.d f17, f15, f15
csrrs x19, fflags, x0
li x11, 2415919069
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x20, x13, (x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f19, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f13, f14, f15, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsub.s f15, f18, f18, dyn
csrrs x15, fflags, x0
li x11, 2415919038
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x15, x20, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f19, f17, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f16, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x17, x16, (x12)
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f13, 9(x8)
csrrs x20, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
slli x19, x13, 22
li x17, -1 # SDModel boundary_value: integer boundary operand
c.addi x17, 3
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x17, x20, (x8)
li x10, 2415919034
li x14, -1 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x14, x16, (x10)
li x20, 7185069128606088024
li x20, 1 # SDModel boundary_value: integer boundary operand
csrrc x19, dpc, x20
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x20, 10(x10)
li x17, 1 # SDModel boundary_value: integer boundary operand
addiw x13, x17, 342
li x15, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x15, x19
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f14, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x13, dyn
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919047
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x13, x15, (x10)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x20, x20, 55
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
add x20, x20, x20
fence.i
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x13, x20, x20
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x16, x19, (x12)
li x20, 0 # SDModel boundary_value: integer boundary operand
c.slli x20, 47
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x17, x20, 27
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x19, 9(x8)
fence.i
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x14, 6(x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f20, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x14, -10
li x16, 1 # SDModel boundary_value: integer boundary operand
mul x19, x16, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f16, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f18, f15, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
ori x20, x17, 1896
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 4(x9)
csrrs x15, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x18
csrrs x16, fflags, x0
fltq.d x18, f19, f20
csrrs x20, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x18, x15, x14
li x11, 2415919054
li x15, 1 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x15, x20, (x11)
li x17, -1 # SDModel boundary_value: integer boundary operand
binvi x18, x17, 56
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x17, 6(x9)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x18
csrrs x16, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.add x14, x14
fle.d x15, f14, f14
csrrs x14, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x18, x15, x18
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x18, x14, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence r, i
fence iorw, orw
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f16, f17, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x20, rne
csrrs x18, fflags, x0
fmaxm.s f17, f13, f16
csrrs x15, fflags, x0
fence.tso
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f13, f16, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x19, x13, 44
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x20, 1(x10)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x18, dyn
csrrs x15, fflags, x0
fmul.s f15, f14, f14, rtz
csrrs x16, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
srl x18, x17, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x15, x18, 8
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 12(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f17, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
flt.s x15, f17, f17
csrrs x16, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 16(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 14(x12)
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f15, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x17, x19, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -8782952852919881339 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4108827713716370533 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f15, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
bexti x13, x20, 13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f18, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x14, x13
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x13, x13
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add x20, x20, x20
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mul x19, x13, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -1164153131816274721 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -8243318579607526172 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f17, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x18, x20, 22
li x17, -1 # SDModel boundary_value: integer boundary operand
add.uw x18, x17, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x19, x19, (x10)
fence.i
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x20, 5(x12)
li x17, -1 # SDModel boundary_value: integer boundary operand
orc.b x15, x17
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x13, x18, x15
fadd.s f14, f17, f17, rmm
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x16, x16, 315
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x17
csrrs x18, fflags, x0
fmaxm.s f15, f20, f17
csrrs x15, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
addw x19, x19, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
maxu x14, x14, x20
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x14, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f16, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x17, x13, x15
fleq.d x14, f20, f18
csrrs x19, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x19, x19, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f14, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x16, x20, x15
fsgnjn.s f20, f16, f16
csrrs x18, fflags, x0
fltq.s x17, f13, f20
csrrs x15, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
addw x19, x14, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f14, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x14, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f20, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.d f17, f16, f17
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x14, -9
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x20, x14
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x14, rmm
csrrs x20, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
srlw x17, x16, x20
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x14, x14, x19
c.nop
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 6(x8)
csrrs x20, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x16, 0(x8)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x14, x14, (x9)
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x19, x15
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 8(sp)
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fmaxm.d f17, f19, f14
csrrs x15, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
srli x15, x15, 46
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f16, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x14, x17, x13
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x16, dyn
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f20, f15, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 12(x9)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpopw x15, x20
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x16, rmm
csrrs x16, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x17, x18, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f18, f17, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fnmadd.s f17, f16, f20, f20, rup
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x18, x13, x14
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x14, 15
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x15, 16
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x15, x20, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x11)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x14, x15, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f18, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f19, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f13, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f19, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmaxm.s f14, f13, f18
csrrs x20, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
bclr x19, x14, x15
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x15, 16(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f18, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
addiw x13, x14, -620
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sext.h x19, x15
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x14, 16(sp)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srai x13, 45
fence.i
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x17, x13, (x11)
li x18, -1 # SDModel boundary_value: integer boundary operand
add.uw x17, x18, x17
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x16, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f15, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x18, x19
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x14, x14, x20
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x18, x14, x13
fli.d f14, 0x1.0p-4
csrrs x15, fflags, x0
fminm.d f17, f16, f18
csrrs x13, fflags, x0
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f16, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x17, x14, x13
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x20, 0(sp)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x16, x20, (x8)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x13, x20, (x10)
li x18, -1 # SDModel boundary_value: integer boundary operand
add.uw x20, x18, x17
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x19, x20, x16
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x18, x17, x15
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 7(x9)
csrrs x17, fflags, x0
fle.d x13, f14, f14
csrrs x20, fflags, x0
fmax.d f19, f18, f18
csrrs x16, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x16, x13, x20
li x18, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x18
csrrs x20, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
addw x19, x14, x13
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x19, x14
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x20, x18, x18
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 8(x11)
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x20, x19
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x16, 3(x10)
fmaxm.d f17, f13, f13
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x20, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f13, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sraw x14, x19, x17
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x20, x16, (x8)
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 4(x10)
csrrs x13, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x17, x19, (x12)
li x15, 1 # SDModel boundary_value: integer boundary operand
mulw x18, x15, x14
li x14, 0 # SDModel boundary_value: integer boundary operand
slt x14, x14, x15
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x17, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x17
csrrs x15, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x13, x15
c.ebreak
c.lui x17, 0xfffee
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x15, x20, x18
fleq.d x14, f14, f18
csrrs x15, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
bexti x20, x17, 29
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f18, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x20, x17, x19
fleq.d x20, f14, f13
csrrs x14, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x19, x16
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f19, f20, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f20, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x18, x14, x19
fence.i
li x13, -1336224783050211383
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x20, time, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f20, f15, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x18, x18, 30
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f19, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sh3add x16, x18, x17
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slt x20, x14, x13
fence.i
flt.s x17, f15, f15
csrrs x17, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
bext x20, x15, x17
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 8(x8)
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 12(sp)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x17, x16, x14
c.ebreak
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f17, f14, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x20, x17
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f15, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x17, x17, 53
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x19, x15, (x11)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x20, x15
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 16(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f13, f14, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.tso
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 0(x9)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f18, f17, f19, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x14, 4(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f14, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x18, 17
fmaxm.s f17, f15, f19
csrrs x20, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x20, x13, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x19, x13, x15
li x17, 1 # SDModel boundary_value: integer boundary operand
bset x16, x17, x13
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x15, x17
fminm.s f14, f17, f18
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f14, f13, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x20, x15
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x15, x16, (x8)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x13, x17
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 0(x11)
li x13, 0 # SDModel boundary_value: integer boundary operand
binv x16, x13, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x15
csrrs x18, fflags, x0
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x17, 16(x9)
fltq.s x20, f19, f20
csrrs x15, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
xori x17, x20, -569
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f19, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f20, f18, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x18, x16
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x17, x19, x17
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x14, x17, x14
li x15, -1 # SDModel boundary_value: integer boundary operand
sh1add x17, x15, x14
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srai x13, 50
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x19, x17, -967
fli.d f16, 65536.0
csrrs x19, fflags, x0
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x14, x15
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x20, x17
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 0(x9)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x17, x14, x17
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x18, x20, x16
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x18, x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x13, x13
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f15, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sh3add x15, x19, x14
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x16, x18, x14
fence w, i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x16, x15, x17
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 0(x12)
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x20, x19, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f17, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.rl x19, x15, (x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f19, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f20, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x14, 7
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 14(x10)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x15, x15, (x10)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f20, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x18, 16(x10)
fence.i
fli.s f18, min
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f20, f13, f14, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x18, x17, x14
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x14, x17, x20
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x16, x16, x18
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x19, x16, (x11)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x17, x14, 1187
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x19, x16, (x9)
li x19, -3173678320470671271
li x19, 0 # SDModel boundary_value: integer boundary operand
csrrs x18, mtval2, x19
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x18, x20
li x16, -1 # SDModel boundary_value: integer boundary operand
sra x15, x16, x17
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x13, 3(x10)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
addi x13, x16, -1423
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 4(x10)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x17, -32
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x13, x19
li x13, 1 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f13, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f20, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f16, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f13, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fltq.s x19, f19, f20
csrrs x20, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x17, x14, 2012
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f20, f13, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
srliw x20, x14, 11
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x20, x15, x15
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binvi x16, x15, 38
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f19, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1312003023 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 3533719942 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f20, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x15, x15, (x8)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x15, x20, x14
flt.s x15, f15, f15
csrrs x19, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x19, x14, x15
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x19, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 3088116737 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 3892219469 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f15, f14, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f18, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x18
csrrs x19, fflags, x0
li x12, 2415919060
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x20, x15, (x12)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srli x18, x20, 11
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x19, x19, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f17, f20, f14, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 1(x11)
csrrs x19, fflags, x0
li x12, 2415919038
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x19, x13, (x12)
li x9, 2415919040
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x13, x15, (x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f14, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrsi x20, mtval, 31
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srli x13, 33
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x18, x17
li x13, 1 # SDModel boundary_value: integer boundary operand
sub x17, x13, x14
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srli x13, 26
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x14, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f18, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919063
li x15, 0 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x15, x14, (x10)
li x13, 0 # SDModel boundary_value: integer boundary operand
ctz x16, x13
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x19, 7(x9)
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 10(x12)
csrrs x19, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
addi x14, x16, -1696
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x19, x19, (x9)
li x9, 2415919044
li x15, 1 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x15, x13, (x9)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x13, x19
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x14, x18, 31
fence.i
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sub x17, x13, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x20, x18
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x19, x15, x15
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x13, x17
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x13, x15, x16
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x16, 11(x12)
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f15, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x13, x15, (x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f19, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x16, x14, (x12)
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
c.nop
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x17, x13, x20
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctzw x18, x18
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x13, x19, (x10)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x14, x16, 41
li x8, 2415919044
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x19, x16, (x8)
fence ior, ior
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x17, x13, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f16, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 0(x11)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f20, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x20, x20, (x10)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x16, x13, x18
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x18, x20, 51
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f17, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
c.nop
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x20, x13, x17
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x19, 10(x8)
c.li x14, -31
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x17, rmm
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f18, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f18, f17, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.and x14, x14
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x16, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x19, x18, 20
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x18, x15
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x16, 5(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f16, f13, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x15, x17, 450
fence.i
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binv x15, x18, x14
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 8(x12)
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x16, x16
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 8(x9)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x19, x19, (x9)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x15, x16
fence.tso
fli.d f17, 0.625
csrrs x18, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x17, x20, 18
li x16, 0 # SDModel boundary_value: integer boundary operand
bseti x16, x16, 13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f19, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x15, x13, (x8)
li x10, 2415919055
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x13, x20, (x10)
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x18, 7(x9)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 16(sp)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x20, x15
c.lui x20, 0x5
li x16, 1 # SDModel boundary_value: integer boundary operand
binvi x15, x16, 4
li x18, -1 # SDModel boundary_value: integer boundary operand
c.slli x18, 41
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x19, x17
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d x15, x20, (x9)
li x13, 1 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x18, rmm
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
fltq.d x13, f18, f18
csrrs x18, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x14, x18
li x10, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 1(x10)
fli.d f14, min
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x18, 1 # SDModel boundary_value: integer boundary operand
srl x16, x18, x15
li x18, 1 # SDModel boundary_value: integer boundary operand
sext.h x16, x18
li x20, 8174362116214158959
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x18, instret, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f19, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x19, x19
li x17, -1 # SDModel boundary_value: integer boundary operand
add.uw x18, x17, x15
li x18, -1 # SDModel boundary_value: integer boundary operand
zext.h x17, x18
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x17, x18, x14
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mul x20, x19, x13
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
xori x18, x14, 28
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.aq x20, x19, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f16, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.d f13, f16, f16
csrrs x20, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x13, x16, (x11)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x13, 37
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x19, x14
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x14, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f13, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sh2add x16, x19, x13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x17, x13
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x13, -19
lui x19, 438272
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fli.d f20, 256.0
csrrs x18, fflags, x0
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 2(x12)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x20, x20
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x16, x20, (x9)
fltq.s x15, f19, f13
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f16, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f14, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x17, 14(x12)
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 11(x11)
csrrs x20, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
minu x13, x19, x16
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x17, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f15, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x13, 59
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x16, rne
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f20, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x16, 1 # SDModel boundary_value: integer boundary operand
and x14, x16, x14
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 8(x12)
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 2(x9)
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x15, x18
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x19
csrrs x20, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x16, x15, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f14, f20, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmax.s f14, f18, f18
csrrs x14, fflags, x0
fltq.d x18, f17, f20
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srai x14, 8
fsub.s f15, f17, f17, rne
csrrs x19, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x13, x20, x15
fmaxm.s f16, f20, f13
csrrs x14, fflags, x0
li x8, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 2(x8)
fmsub.s f19, f16, f16, f17, rmm
csrrs x19, fflags, x0
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x19, x17
li x16, -1 # SDModel boundary_value: integer boundary operand
or x20, x16, x19
li x19, -1 # SDModel boundary_value: integer boundary operand
clzw x13, x19
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 16(sp)
li x15, -1 # SDModel boundary_value: integer boundary operand
clz x19, x15
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f15, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f13, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x14, 13(x11)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x16
csrrs x15, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x14, x14
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x17, x20, x15
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x15, 61
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add x13, x19, x16
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x17, rup
csrrs x14, fflags, x0
li x12, 2415919066
li x15, 0 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x15, x13, (x12)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x16, x14
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
minu x20, x18, x17
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 8(x10)
fmadd.s f15, f15, f15, f20, rmm
csrrs x20, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x19
csrrs x17, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
addi x17, x17, 1731
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
or x20, x17, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f13, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x16
csrrs x13, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x13, 8(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f13, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x16, x17, x17
li x13, -1 # SDModel boundary_value: integer boundary operand
bexti x19, x13, 7
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x19, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f19, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f14, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
flt.d x17, f15, f15
csrrs x17, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x17, rtz
csrrs x17, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
slli.uw x20, x16, 55
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x20, x13
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f15, 1(x12)
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnj.s f17, f16, f16
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.add x15, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
srl x14, x20, x19
li x10, 2415919033
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x16, x13, (x10)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
slti x15, x13, 1411
li x14, 1 # SDModel boundary_value: integer boundary operand
c.mv x14, x14
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
ctz x20, x14
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x20, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f18, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x16, x14, x18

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