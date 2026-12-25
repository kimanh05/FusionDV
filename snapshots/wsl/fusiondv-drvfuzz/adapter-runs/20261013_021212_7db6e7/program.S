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
li x13, 0xad9d9058d9ef3c80
li x14, 0xb650e74a0d384810
li x15, 0x59e07c20998e70e7
li x16, 0xdf76f5042ae43e4b
li x17, 0x6a69d2fd2925e0ec
li x18, 0xbcc61a40e7993c5d
li x19, 0x7a34021c53dfa23f
li x20, 0x5a6f9d6252e3bf7a
li x8, 0xf88522d5767bdda6
fmv.d.x f13, x8
li x8, 0xb83905ddad2524b4
fmv.d.x f14, x8
li x8, 0x9602cac868c353ea
fmv.d.x f15, x8
li x8, 0x751070c37b0588fc
fmv.d.x f16, x8
li x8, 0x58aaeda20fc9a055
fmv.d.x f17, x8
li x8, 0xa1fee55ce6ffe106
fmv.d.x f18, x8
li x8, 0x1c88e37aee9943b5
fmv.d.x f19, x8
li x8, 0x395590417245b470
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe26d48d8859e556a
sd x10, 0(x9)
li x10, 0xbda412cfc73f0f38
sd x10, 8(x9)
li x10, 0xcd7f884263eb344a
sd x10, 16(x9)
li x10, 0xde5f142c48cc00c5
sd x10, 24(x9)
li x10, 0x6b49bb7d84a09fe5
sd x10, 32(x9)
li x10, 0x3ab514e95dc7f461
sd x10, 40(x9)
li x10, 0xfafefdc8e7455722
sd x10, 48(x9)
li x10, 0xf8cbe6d316baae8
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fltq.d x17, f18, f18
csrrs x13, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x16, x17, x16
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x16, 2(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f18, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 31
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x17, mcause, x17
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x13, x16, (x11)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x18, x17
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x19, x14, x20
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x19, x13, x13
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x18, x19
c.ebreak
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 8(x8)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
srli x20, x14, 46
li x19, 1 # SDModel boundary_value: integer boundary operand
binv x19, x19, x17
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x20, rne
csrrs x16, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x19, x16
fltq.s x15, f20, f16
csrrs x19, fflags, x0
fli.d f14, 0x1.0p-16
csrrs x16, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x18, x13
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x15
csrrs x19, fflags, x0
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x16, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f14, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x15, 27
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f17, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x13, x15, 1046
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x20, x17, 31
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x17, x19, (x9)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
xori x16, x18, -1520
li x15, 1 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
c.li x17, -13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x15, x14
li x18, 0 # SDModel boundary_value: integer boundary operand
sra x20, x18, x15
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x14, x13, 18
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 2(x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f15, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x14
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f18, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x14
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f18, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x20, x20, 24
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f16, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.d x16, f13, f13
csrrs x20, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
subw x14, x16, x15
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 4(x9)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f20, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.tso
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x20, x18, (x10)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x20, x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f14, f19, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 4(x8)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclri x17, x15, 29
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f14, f18, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x16, x15, 30
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x20, x13, x16
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f14, 2(x11)
csrrs x13, fflags, x0
fence.i
li x19, -1 # SDModel boundary_value: integer boundary operand
and x13, x19, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f14, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
feq.d x16, f17, f17
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f18, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f15, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
div x19, x15, x19
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x18, x17, 211
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x15, x17
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x19, x13
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
andi x17, x17, 91
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x14, 6
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x16, x13, 56
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.aq x19, x15, (x9)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x13, 8(sp)
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x18, x17
csrrsi x18, fflags, 21
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f14, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f13, f14, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
slli x17, x18, 29
flt.d x19, f18, f18
csrrs x13, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sext.b x15, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f20, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919034
li x14, 0 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x14, x15, (x8)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x16, x16, (x11)
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 16(x11)
fence.i
li x18, 0 # SDModel boundary_value: integer boundary operand
sltu x16, x18, x17
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f16, f18, f19, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x18, x13, x15
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x13
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
add x20, x16, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x14, 1(x11)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
or x13, x15, x18
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
subw x16, x19, x16
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 8(sp)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x13, x18, (x8)
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x16, 3(x12)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x20, x18
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x16, x15, x14
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
ori x16, x14, -706
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x16, x19, (x11)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x13, x15, 9
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f19, f13, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sraiw x14, x16, 2
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x16, x16, x13
li x15, 0 # SDModel boundary_value: integer boundary operand
c.or x13, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f18, f14, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x19, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f18, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
sll x20, x15, x14
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x20, x19, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f15, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x15
csrrs x14, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x19, x20, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f18, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x18, x14, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f20, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
clzw x19, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f17, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f15, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x15, x14, 1366
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x14, x17, x14
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x19, x15, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f20, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919051
li x15, 0 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x15, x15, (x11)
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x16, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f14, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x17, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f18, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x18
csrrs x20, fflags, x0
fnmadd.s f17, f18, f18, f13, rup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.nop
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x15, x15
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x17, x19, (x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f17, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x19, x13, 530
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x20, x20, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f19, f18, f20, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x20, -8
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x15, x15, 2043
fence.i
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 0(x12)
li x15, -1 # SDModel boundary_value: integer boundary operand
slliw x16, x15, 18
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x15, x14, 19
li x19, -1 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x19, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f15, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x19, x16, 7
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x19, x14, 1170
li x12, 2415919034
li x18, 1 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x18, x14, (x12)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x19, rmm
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f18, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
binv x16, x20, x13
li x19, 1 # SDModel boundary_value: integer boundary operand
binvi x20, x19, 42
li x12, 2415919038
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x17, x17, (x12)
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f18, 15(x9)
csrrs x19, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x15, x17, 2
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x14, x18
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x16, x16, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f15, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
minu x15, x15, x20
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
fence.i
csrrwi x18, fcsr, 31
li x13, 0 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x15, x19, x15
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x13, x17, (x8)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f18, 0(x11)
csrrs x15, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x19, x18, 22
li x15, -1 # SDModel boundary_value: integer boundary operand
xor x17, x15, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x14
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
ctz x17, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f14, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 4(x9)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x16, x15, 14
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x13, x13
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x16, x20
li x18, -1 # SDModel boundary_value: integer boundary operand
slti x14, x18, 1248
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x19, x19, 21
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f17, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x14, rup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f19, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x19, dyn
csrrs x14, fflags, x0
li x20, -6883098364308655039
li x20, 1 # SDModel boundary_value: integer boundary operand
csrrs x16, instret, x20
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x13, x16, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f18, f14, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
mulhu x17, x16, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x14, x16, x13
li x19, -1 # SDModel boundary_value: integer boundary operand
sext.b x17, x19
fnmsub.d f13, f15, f15, f13, rdn
csrrs x17, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x15, x14, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f15, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f20, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x16, x20, x15
li x18, 1 # SDModel boundary_value: integer boundary operand
addw x19, x18, x16
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x16, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
clz x14, x13
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x19, x20, x15
li x17, -1 # SDModel boundary_value: integer boundary operand
mulw x14, x17, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f19, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x15, x20, x14
li x17, 0 # SDModel boundary_value: integer boundary operand
mulh x13, x17, x14
lui x14, 139264
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x17, x14, 8
li x12, 2415919047
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x18, x20, (x12)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f17, f19, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919056
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x14, x16, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
binv x16, x16, x16
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x16, x14
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srai x13, 46
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f17, f20, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919044
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x19, x16, (x10)
li x9, 2415919053
li x17, -1 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x17, x17, (x9)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x16, x13, 453
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x15, x17
fleq.s x17, f13, f18
csrrs x13, fflags, x0
fnmadd.s f20, f14, f13, f13, dyn
csrrs x13, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x20, x16, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
add x15, x15, x15
li x19, 0 # SDModel boundary_value: integer boundary operand
clzw x13, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1471969298068260042 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -8040756912433431672 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f17, f14, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f19, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f15, 0(x8)
csrrs x19, fflags, x0
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 15(x12)
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x13, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f18, f15, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 353170039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f18, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x16, x18, 26
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x15, x17, x14
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x14, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f16, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x14, x19
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x18, x17, 28
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x14, x14
fence.i
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x19, x15
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x16, x14, (x8)
li x18, 0 # SDModel boundary_value: integer boundary operand
slti x19, x18, -412
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x13, x19, x13
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x19, 10(x10)
li x13, -1 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x13, x20, x13
fleq.s x15, f19, f20
csrrs x18, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
slli x18, x14, 0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x13, x13, x15
li x18, -1 # SDModel boundary_value: integer boundary operand
srai x13, x18, 39
li x14, 1 # SDModel boundary_value: integer boundary operand
srl x14, x14, x15
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x15, x15, (x11)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x13, x20, (x12)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x14, x18, x17
csrrwi x17, frm, 9
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f20, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.and x13, x14
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x16, x17, 874
fle.d x18, f14, f14
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f17, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f16, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x16, x20
c.ebreak
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x16, x19, x16
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x18, x18, (x8)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f18, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x16, x17, x15
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f19, 13(x9)
csrrs x13, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x17, x17, 57
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f13, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f19, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
srlw x18, x13, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.s f16, f16, f14
csrrs x19, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x19, x17, (x10)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x13, x17, 44
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x13, x16, x14
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f15, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x18, 12(x10)
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x15, x13, x14
li x8, 2415919039
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x13, x18, (x8)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 16(sp)
li x13, -1 # SDModel boundary_value: integer boundary operand
bset x18, x13, x17
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x18, x19, (x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f19, f17, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f19, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
flt.d x13, f17, f17
csrrs x20, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
c.addi x17, -2
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x16, x13, x17
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x17, rdn
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x13, x14
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x19, dyn
csrrs x14, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x19, x20, x18
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 14(x8)
li x13, 1 # SDModel boundary_value: integer boundary operand
c.andi x13, 14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f18, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x18, -17
li x13, -1 # SDModel boundary_value: integer boundary operand
slti x20, x13, -1111
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f15, f18, f17, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x15, x20
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x14, x17, 44
fence i, io
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x20, x19, (x11)
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x18, x17
c.lui x18, 0x1f
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x20, 2(x11)
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x18, 7(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f19, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x18, 0(x10)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x14, x17, 14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f20, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x20, x20, x16
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x16, x20
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x13, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f20, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x17, x15, (x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2122779265 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1323096798 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f13, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnj.s f16, f16, f16
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f20, f19, f18, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x13, 21
fminm.s f16, f19, f18
csrrs x14, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x13, x19, -812
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x13, 0 # SDModel boundary_value: integer boundary operand
cpopw x20, x13
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x17, 12(x12)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x16, x17, (x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f20, f17, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.nop
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x13, 18
li x19, 1 # SDModel boundary_value: integer boundary operand
xori x15, x19, 1557
li x15, 1 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x17, x17, 52
fminm.s f20, f20, f15
csrrs x20, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x13, 17
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x13, rtz
csrrs x19, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
c.mv x16, x19
li x11, 2415919062
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x13, x13, (x11)
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 12(x12)
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x17, x17
fminm.s f14, f14, f20
csrrs x18, fflags, x0
fleq.s x16, f20, f13
csrrs x18, fflags, x0
li x10, 2415919042
li x13, 0 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x13, x17, (x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f13, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f17, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f19, 4(x10)
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f18, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x18, x16
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x20, x15, x15
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 13(x10)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x18, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f18, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f20, f18, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x14, x20
li x9, 2415919063
li x19, 1 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x19, x20, (x9)
fmaxm.s f20, f17, f16
csrrs x15, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x19, rup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x15, x15, x14
fminm.d f17, f13, f19
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x17, x14, x20
c.nop
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
srai x18, x15, 34
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x14, 19
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x15
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f13, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x17, 16(sp)
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 13(x10)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x17, x20, x13
fmaxm.d f19, f17, f20
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f13, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
fmaxm.d f15, f19, f14
csrrs x16, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x18, x16, (x11)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x16, x13, x20
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x14, x16, (x11)
li x17, -6509138273208559782
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrw x14, mtval, x17
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x17, x20, x13
fli.s f15, 0.5
csrrs x16, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
srai x14, x19, 4
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 0(x9)
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x19, -1 # SDModel boundary_value: integer boundary operand
sltu x18, x19, x14
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x14
csrrs x13, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x14, x16
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x19, rne
csrrs x14, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 8(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.d x18, f14, f19
csrrs x19, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
slt x20, x20, x17
li x12, 2415919051
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x14, x15, (x12)
fminm.d f18, f13, f19
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f14, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sh2add x15, x18, x16
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 16(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f15, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x20, x14, (x12)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f16, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x18, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f19, f15, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f14, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x18, x13, (x8)
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x17, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f18, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x14, 33
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f17, f16, f17, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x17, x15, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x14, 5
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f14, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f20, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x14, 0 # SDModel boundary_value: integer boundary operand
maxu x17, x14, x19
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f18, f17, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x15, dyn
csrrs x16, fflags, x0
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x18, x19
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x18, 4(x8)
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x16
csrrs x13, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sub x17, x19, x17
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x13, x19
li x15, 1 # SDModel boundary_value: integer boundary operand
cpop x20, x15
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x20
csrrs x13, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
sllw x20, x20, x16
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x20, x19, (x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f15, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclri x15, x19, 59
li x13, -1 # SDModel boundary_value: integer boundary operand
slliw x20, x13, 7
li x19, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x19, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmin.d f16, f14, f14
csrrs x15, fflags, x0
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x15, 13(x9)
flt.s x19, f18, f18
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f15, f18, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 0(x10)
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 16(x11)
fminm.s f14, f14, f16
csrrs x16, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x17, x19
li x19, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x19, x17
li x11, 2415919072
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x15, x16, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f16, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f17, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x17, x18
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 12(x12)
csrrs x16, fflags, x0
fli.s f15, -1.0
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x15, 6
li x16, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x16, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f19, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f15, f20, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 12(x9)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f18, f13, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fleq.d x16, f15, f18
csrrs x15, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x13, x14, -759
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x13, 8(x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f19, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x14, x16, (x10)
fence ir, r
li x15, -1 # SDModel boundary_value: integer boundary operand
c.add x18, x15
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x14, x16
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x13, x13
li x13, 0 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x19, 8(sp)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x17, x13, x18
fli.s f20, 0x1.0p-15
csrrs x18, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x16, x15, x14
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x15, rmm
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x16, x17, (x12)
fli.d f18, 0x1.0p-16
csrrs x14, fflags, x0
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 12(x9)
li x11, 2415919048
li x14, 0 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x14, x15, (x11)
c.li x16, 28
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f14, f20, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x18, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f15, f14, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
srl x13, x17, x16
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x18, x14, (x8)
li x20, 0 # SDModel boundary_value: integer boundary operand
xor x17, x20, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f15, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 16(x10)
li x14, -1 # SDModel boundary_value: integer boundary operand
clzw x17, x14
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x18, x18, (x8)
li x17, 1 # SDModel boundary_value: integer boundary operand
ctz x14, x17
li x16, 0 # SDModel boundary_value: integer boundary operand
max x17, x16, x17
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x14, 11(x9)
li x17, 1 # SDModel boundary_value: integer boundary operand
xori x16, x17, -1875
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
xor x19, x20, x17
fence.i
flt.s x17, f20, f20
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
bext x17, x15, x17
li x16, -1 # SDModel boundary_value: integer boundary operand
slti x17, x16, -1750
li x13, 0 # SDModel boundary_value: integer boundary operand
bset x17, x13, x14
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x16, x19, 22
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 5(x11)
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x15, dyn
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sub x19, x13, x18
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x19, x17
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srli x16, x13, 16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f18, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x17, x18, 14
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.b x18, x17
fmaxm.s f20, f18, f19
csrrs x17, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x20, x13, x19
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x15, x19, x20
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x18, x13, (x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f19, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f13, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmaxm.d f15, f15, f13
csrrs x17, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x17, x18, 46
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x13, x19, 695
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x16, x17, x14
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x13, x18, -780
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f18, f16, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x17, 15(x10)
li x20, 0 # SDModel boundary_value: integer boundary operand
ctz x14, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f14, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x16, x18, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x16
csrrs x20, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mul x17, x14, x14
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x15, x20, x20
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f17, 9(x11)
csrrs x19, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sra x13, x16, x18
li x18, 1 # SDModel boundary_value: integer boundary operand
sltiu x16, x18, 189
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x13, x13, (x10)
c.nop
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
subw x17, x20, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f17, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x13, 43
li x14, -1 # SDModel boundary_value: integer boundary operand
bext x14, x14, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f13, f15, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x19, x15, 1893
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f17, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x14, x16
c.ebreak
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f16, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f19, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
c.nop
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 12(x9)
c.lui x19, 0xffff4
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
binv x17, x17, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.ebreak
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x15, x15, x19
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x19, 14
fli.d f15, 1.0
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x20, x14, 16
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x15, x20, x18
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x16, rmm
csrrs x16, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
srliw x14, x15, 10
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x19, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f19, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 117425746573582417 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -5136605587220588229 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f19, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f19, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x15, rmm
csrrs x19, fflags, x0
li x9, 2415919045
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x15, x15, (x9)
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x13, 2(x12)
li x17, 1 # SDModel boundary_value: integer boundary operand
min x15, x17, x13
fmin.d f20, f19, f19
csrrs x14, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x17, x18, x19
lui x15, 339968
fltq.d x20, f13, f17
csrrs x17, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 8(x8)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x13, dyn
csrrs x16, fflags, x0
fence.i
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x16, 11
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x16
csrrs x19, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x14, x13
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
ctz x19, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f18, f17, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x13, rmm
csrrs x16, fflags, x0
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x18, 2(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919043
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x17, x16, (x11)
li x10, 2415919053
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x13, x18, (x10)
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 8(x10)
fli.s f13, 0.5
csrrs x18, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x17, x20
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f19, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x15, x13, (x9)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x13, x16, 40
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x15, x14, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f20, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x18, rne
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x16, x14, x17
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclri x14, x19, 46
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 14(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f14, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x17, 4(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x16, 1 # SDModel boundary_value: integer boundary operand
mulhsu x18, x16, x16
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x15, 8(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f15, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.aq x13, x15, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x20, x19, x15
li x18, 0 # SDModel boundary_value: integer boundary operand
slliw x18, x18, 30
fence.i
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x18, x20
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x20, x15, x17
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sra x17, x14, x20
fence.i
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x15, x16, x18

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