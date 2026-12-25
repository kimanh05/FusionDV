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
li x13, 0x3c556c483272a9a4
li x14, 0x944360e780bd8e70
li x15, 0xe6aad1cfe634ae64
li x16, 0x2321a43da76e6fa8
li x17, 0xb2e744047ca9d645
li x18, 0x673468cd748ea7ca
li x19, 0x3ed4f47cef84920a
li x20, 0x36ea927a6acb1a8a
li x8, 0xeec56df998f19ecc
fmv.d.x f13, x8
li x8, 0x642721ffb67c5861
fmv.d.x f14, x8
li x8, 0x644c2b815fdc9a27
fmv.d.x f15, x8
li x8, 0xd64e011f32a80f3e
fmv.d.x f16, x8
li x8, 0x180a5448613d1ed4
fmv.d.x f17, x8
li x8, 0x39dad262220e8ce6
fmv.d.x f18, x8
li x8, 0x9573c8d48fc96977
fmv.d.x f19, x8
li x8, 0xd0ca0d44c15c790d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x9c54610ea27ec412
sd x10, 0(x9)
li x10, 0x984280b16f82f1e8
sd x10, 8(x9)
li x10, 0xf1e8f5c594d63318
sd x10, 16(x9)
li x10, 0xf3cefb2c58b7233
sd x10, 24(x9)
li x10, 0x44032239a4a6132c
sd x10, 32(x9)
li x10, 0x57e33642774bd7d9
sd x10, 40(x9)
li x10, 0x408551093da340f4
sd x10, 48(x9)
li x10, 0x8f84413b4efc7d8f
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x13, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f15, f18, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3243657451 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 497409199 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f13, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919070
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x19, x14, (x12)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
c.addi x15, 2
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x19, x19, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x15
csrrs x19, fflags, x0
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 4(x9)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x13, x19, x14
li x16, 1 # SDModel boundary_value: integer boundary operand
bclri x14, x16, 14
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.rl x18, x14, (x12)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 0(x10)
li x13, -1 # SDModel boundary_value: integer boundary operand
minu x17, x13, x17
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
orc.b x19, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2181597366571800423 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4544294636463710032 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f13, f17, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f13, f20, f19, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sll x19, x16, x19
fleq.d x15, f16, f17
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f17, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x19, x18, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919055
li x13, 1 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x13, x19, (x11)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x14, 7
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x16, x13, (x9)
fence.tso
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x15, x15, 6
li x11, 2415919039
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x19, x18, (x11)
li x20, 1 # SDModel boundary_value: integer boundary operand
sll x19, x20, x20
c.ebreak
li x16, 0 # SDModel boundary_value: integer boundary operand
addiw x15, x16, -250
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f20, f18, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.tso
fence.i
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 9(x9)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x15, -21
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x18, x16, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f17, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x20, x17
li x16, 0 # SDModel boundary_value: integer boundary operand
add.uw x18, x16, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f18, f16, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f19, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f15, f16, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
binv x16, x18, x18
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x19, rmm
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f20, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f18, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f16, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.tso
li x20, 1 # SDModel boundary_value: integer boundary operand
orc.b x14, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f20, f18, f13, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x20, x18, x19
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x17, x13, 59
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f19, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
ctzw x19, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmaxm.d f19, f17, f13
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f18, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f15, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x16, x15
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x15, x14
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x13, rtz
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f14, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 8(sp)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f18, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fli.d f18, 1.0
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8712430053914408331 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -2753089792345203550 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f15, f19, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fleq.s x15, f19, f14
csrrs x19, fflags, x0
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x18, 1(x11)
li x13, -1 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x19, x17, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
lui x19, 65536
li x18, 79133790103813309
li x18, 0 # SDModel boundary_value: integer boundary operand
csrrc x16, mscratch, x18
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f16, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x20, 27
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x13, 20
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x14, x20, 13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f15, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x20, x16
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x19, x20, 882
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f15, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
slli x14, x19, 44
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f16, f14, f17, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x18, x15, (x9)
li x15, -1 # SDModel boundary_value: integer boundary operand
addw x15, x15, x13
li x19, -1 # SDModel boundary_value: integer boundary operand
cpopw x16, x19
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x16, x17, 31
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f20, f13, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 16(sp)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 0(x9)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x16, x19, (x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f20, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.aq x13, x16, (x9)
c.ebreak
fleq.s x16, f18, f20
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x13, -3
li x19, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x19, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fleq.s x19, f14, f17
csrrs x15, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 8(x9)
li x19, 1 # SDModel boundary_value: integer boundary operand
srli x18, x19, 45
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x14, x18, x14
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x15, x20, 6
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x13
csrrs x14, fflags, x0
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f17, 6(x8)
csrrs x16, fflags, x0
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x19, x17, x17
fmaxm.s f14, f18, f20
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f13, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x18, x20
fminm.d f16, f13, f14
csrrs x20, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 6(x11)
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f20, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x13
csrrs x19, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x14, x15
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x14, x13, (x9)
li x10, 2415919068
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x16, x16, (x10)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x16, rdn
csrrs x18, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x13, x20, 28
c.li x13, -11
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f20, f13, f17, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sraw x14, x19, x19
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 4(sp)
li x14, -1 # SDModel boundary_value: integer boundary operand
bset x13, x14, x18
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x19, x15, 43
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x14, x17, x19
fminm.s f20, f14, f13
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f16, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x18, x20, x16
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srli x13, 17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f15, f19, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x16, x16, 58
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x13, x20
c.nop
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x15, x20
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x19, x18, (x10)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x18, x19, 30
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x19, x14
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x16, x19
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 0(sp)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x20, x16, x17
fmsub.d f13, f16, f16, f19, rup
csrrs x13, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 0(x10)
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x19, 5(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x17, x14
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f19, 15(x9)
csrrs x16, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x15
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f14, f16, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x15, 11
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f15, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x17, x19, (x12)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f13, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -439642789420709510
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x16, time, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f18, f20, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
addi x18, x16, -706
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x15, 16(x9)
li x17, 1 # SDModel boundary_value: integer boundary operand
max x17, x17, x18
fence.i
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binv x16, x15, x19
fsgnjn.s f16, f15, f15
csrrs x17, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x14, 13
li x19, 0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrw x20, frm, x19
fence.tso
feq.d x17, f15, f15
csrrs x19, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 0(sp)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x16, x20, 11
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x19, 25
fminm.d f17, f19, f17
csrrs x18, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x18, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f15, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x18
csrrs x19, fflags, x0
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x20, x13
li x16, -1 # SDModel boundary_value: integer boundary operand
srlw x18, x16, x13
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x20, x20, x16
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x17
csrrs x15, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x17, x19, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f17, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 1(x11)
li x8, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 2(x8)
csrrs x15, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x20, x17, 843
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x16, 16(x8)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x14, x19, x20
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x16, x17, -852
fsgnjx.s f13, f19, f19
csrrs x15, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x13, 15
li x13, 1 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x18, x15, (x9)
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x18, x20
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 8(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f18, f15, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.ebreak
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x20, x19
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 0(x12)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x19, x20, (x9)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x15, x13, x17
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
ori x15, x14, 568
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f13, f19, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x14, x20, x20
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x18, x15, (x8)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x17, x20, (x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f17, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmaxm.s f18, f19, f15
csrrs x15, fflags, x0
fence.i
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x17, x16, (x8)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x20, x19, -1138
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctzw x13, x18
li x15, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x15
csrrs x16, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x19, x14, -1538
c.ebreak
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctzw x17, x18
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x19, x17, (x8)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x17, x14, x18
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x19, x15, x20
li x16, 0 # SDModel boundary_value: integer boundary operand
sltu x20, x16, x18
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 5(x10)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x20, x19, x15
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x19, x16, x16
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x17, x14, x18
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 16(sp)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x14, -31
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x16, x17, 12
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x19, rmm
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
xor x20, x13, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f18, f14, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
add x20, x17, x16
fmul.s f19, f20, f20, rdn
csrrs x15, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
orc.b x20, x15
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x19, x18, (x11)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x17, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.add x16, x14
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add x15, x13, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f17, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fminm.d f18, f13, f17
csrrs x18, fflags, x0
c.nop
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x15, -1 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x19, -1 # SDModel boundary_value: integer boundary operand
clzw x19, x19
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x13, x20, (x9)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x19, x17, (x10)
li x14, 3191791115178229053
li x14, 0 # SDModel boundary_value: integer boundary operand
csrrw x18, mscratch, x14
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x18, x17, x16
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x17, x18, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f18, f16, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f19, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.rl x15, x18, (x11)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x13, 2
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
ctz x19, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 962969559 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f19, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x20, x14, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f15, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919032
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x18, x20, (x8)
li x18, 0 # SDModel boundary_value: integer boundary operand
c.slli x18, 6
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 10(x11)
csrrs x20, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x19
csrrs x14, fflags, x0
fminm.d f15, f16, f15
csrrs x14, fflags, x0
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 6(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x10)
li x19, 0 # SDModel boundary_value: integer boundary operand
c.addiw x19, -1
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 13(x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f14, f15, f17, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 4(sp)
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f14, 12(x11)
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f18, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x19, x19, x17
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add.uw x17, x19, x18
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x16, x14, x17
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x18, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f17, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.li x17, 1
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x18, x17
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x16, rup
csrrs x16, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x20, x20, 36
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f17, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
sub x14, x18, x17
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x16, rdn
csrrs x15, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
mulhu x17, x18, x16
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x20, x20, (x9)
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f17, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919051
li x14, 0 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x14, x18, (x9)
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x19, 14(x9)
li x18, 1 # SDModel boundary_value: integer boundary operand
clzw x18, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 0(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x15, x16, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f13, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrsi x17, frm, 24
li x16, 0 # SDModel boundary_value: integer boundary operand
xor x18, x16, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
mul x15, x14, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f14, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f15, f14, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x17, x17
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x15, x18, x20
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x15, x17
li x19, 1 # SDModel boundary_value: integer boundary operand
cpopw x15, x19
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x19, x15, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f14, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x15, x13, (x12)
lui x15, 970752
li x14, 0 # SDModel boundary_value: integer boundary operand
c.mv x14, x14
fnmsub.d f19, f13, f13, f20, rtz
csrrs x14, fflags, x0
lui x13, 679936
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x13, 4(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f16, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x19, x18, (x11)
li x20, 0 # SDModel boundary_value: integer boundary operand
mulh x16, x20, x20
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x20, x17
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x15, rmm
csrrs x14, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
zext.h x17, x19
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 8(x8)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x17, x20
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x15, rtz
csrrs x19, fflags, x0
fence.i
li x10, 2415919048
li x13, 0 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x13, x15, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f19, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f20, f17, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x18, x19, 13
c.li x13, -26
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f20, f19, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x16, x18, -523
li x8, 2415919040
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x19, x15, (x8)
fmaxm.d f18, f14, f20
csrrs x17, fflags, x0
fence.i
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x14, x17
li x15, 1 # SDModel boundary_value: integer boundary operand
sh3add.uw x17, x15, x14
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x16, 13(x11)
c.li x16, 29
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x20, x18, 11
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f15, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
addw x15, x13, x16
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 8(x8)
li x13, -1 # SDModel boundary_value: integer boundary operand
sltu x20, x13, x17
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x19, x19
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x20, 7(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f13, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x17, x17, -200
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x13, x15, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f13, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x17, rne
csrrs x13, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x15, x16, 47
li x10, 2415919046
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x20, x17, (x10)
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x17, rdn
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f20, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x13, x14, -2042
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
max x15, x19, x14
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x18, x15, 11
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f17, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
ori x16, x14, 444
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f13, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x20, x17, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x18, x13, (x12)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mul x13, x19, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f13, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 9(x11)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x15, x13, 20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f14, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x16, 12(x12)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x19, x14, x14
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x13, 9(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f17, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fleq.d x14, f14, f15
csrrs x13, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x20, x19, 40
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x18, x18, 27
li x18, 1 # SDModel boundary_value: integer boundary operand
mulhu x19, x18, x16
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
ctzw x19, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f14, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
andi x14, x18, 478
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x14, x15
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x15, x18, (x9)
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x14, x20
li x15, -1 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f15, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fltq.s x16, f20, f18
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f13, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
ctz x18, x20
fltq.d x17, f19, f17
csrrs x19, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x18, 12(sp)
fnmsub.d f14, f13, f19, f19, dyn
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f19, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 1(x12)
li x17, 0 # SDModel boundary_value: integer boundary operand
c.slli x17, 14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f19, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f16, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f16, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 3(x11)
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x15, x15
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 3(x11)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x15, x19, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f14, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x18
csrrs x18, fflags, x0
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x14, x15
li x17, 1 # SDModel boundary_value: integer boundary operand
slli.uw x15, x17, 33
lui x14, 90112
li x17, -1 # SDModel boundary_value: integer boundary operand
sllw x17, x17, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f18, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f15, f20, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x13, x14
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f14, 16(x10)
csrrs x15, fflags, x0
fence.i
li x19, 0 # SDModel boundary_value: integer boundary operand
ori x20, x19, -1670
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f13, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x18, x16
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x20, x18, 16
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x17, x17, x17
li x16, -1 # SDModel boundary_value: integer boundary operand
slli.uw x15, x16, 17
li x18, -1 # SDModel boundary_value: integer boundary operand
sext.b x15, x18
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x17, x18
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x17, x19, 52
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x17, x16
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x20, x14
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x17, x14, (x9)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x16, x17, x19
li x13, -1 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f20, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919032
li x13, 1 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x13, x20, (x11)
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x14, 2(x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f18, f19, f16, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w x17, x19, (x9)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x20, x20, (x10)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 0(sp)
li x16, 1 # SDModel boundary_value: integer boundary operand
cpopw x17, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f14, f19, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
bext x15, x16, x20
li x19, 1 # SDModel boundary_value: integer boundary operand
andi x16, x19, 2032
fence or, w
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 8(x11)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x14
csrrs x19, fflags, x0
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f16, 11(x8)
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
cpop x20, x15
li x14, -1 # SDModel boundary_value: integer boundary operand
sra x14, x14, x17
fltq.d x15, f16, f19
csrrs x20, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x15, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f13, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sllw x16, x15, x14
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x18, x14, (x9)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x19, x13, (x10)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x13, 16(sp)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
xori x19, x13, -1858
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x20, x18, 588
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f18, f16, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
srli x16, x14, 19
fltq.s x14, f16, f15
csrrs x18, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
c.slli x16, 10
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x14, x18, 17
fleq.s x20, f16, f18
csrrs x13, fflags, x0
c.li x16, 4
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
clz x16, x17
c.lui x18, 0xfffed
c.li x20, 9
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x14, x17
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.aq x15, x19, (x12)
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x14, 4(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f16, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x14, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f14, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fdiv.s f18, f18, f18, dyn
csrrs x14, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x18, x20, x20
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
bclri x15, x16, 58
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x20, x19, (x10)
li x18, 0 # SDModel boundary_value: integer boundary operand
slti x19, x18, -2038
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f17, 13(x12)
csrrs x20, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x15
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x19, x17, x17
li x16, 0 # SDModel boundary_value: integer boundary operand
mulhsu x18, x16, x17
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x20, x18, x20
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x17, x20, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 16(x12)
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x13, 3(x10)
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 12(x8)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x16, x19
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x15, x17, (x12)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x14, x14, (x12)
fence.i
fli.s f17, 1.5
csrrs x14, fflags, x0
csrrsi x14, mcause, 15
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x18, x19, 32
fence.i
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
slli x16, x20, 57
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x13, 9
li x19, 1 # SDModel boundary_value: integer boundary operand
srl x18, x19, x14
li x13, 1074270928
li x13, 1 # SDModel boundary_value: integer boundary operand
csrrs x14, dcsr, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f19, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
fence.tso
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x18, x16, x19
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.rl x16, x17, (x9)
li x12, 2415919067
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x17, x16, (x12)
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 14(x12)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x17, x13, x13
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x14, x15, 57
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d x13, x15, (x8)
fminm.s f19, f17, f15
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f18, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f17, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
clz x15, x18
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x13, x15
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x15, x17, x17
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 9(x12)
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 8(x12)
csrrs x17, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x20, dyn
csrrs x19, fflags, x0
fence rw, iorw
li x13, -1 # SDModel boundary_value: integer boundary operand
sll x19, x13, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f20, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x18, 26
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 16(sp)
li x14, 0 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x18, x20
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f15, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
bext x15, x18, x18
fence.i
li x11, 2415919039
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x19, x17, (x11)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x18, x18
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x20, x15, (x9)
li x12, 2415919058
li x16, 0 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x16, x19, (x12)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x15, x17, 19
c.ebreak
li x19, 0 # SDModel boundary_value: integer boundary operand
ctz x13, x19
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f16, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f13, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 7522794084364995600
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x16, dscratch0, x13
fmsub.d f16, f13, f13, f16, rtz
csrrs x18, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x13
csrrs x19, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f18, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
bseti x14, x19, 28
li x17, -1 # SDModel boundary_value: integer boundary operand
clz x15, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f19, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f13, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
cpop x13, x19
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f13, f18, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x13, x13, (x9)
fmaxm.s f13, f14, f17
csrrs x20, fflags, x0
li x9, 2415919058
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x20, x19, (x9)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f20, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x19, x14, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f16, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
mulhsu x17, x13, x18
fleq.d x15, f17, f15
csrrs x16, fflags, x0
li x10, 2415919063
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x16, x16, (x10)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f16, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.ebreak
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x20, x16, 49
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f13, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x17, x14, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f14, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x14, -23
lui x20, 688128
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x20, x19, (x8)
fleq.d x19, f18, f15
csrrs x14, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
max x16, x15, x15
fmadd.s f17, f16, f16, f18, dyn
csrrs x14, fflags, x0
fadd.s f18, f20, f20, rup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f18, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.or x14, x14
fence.i
li x13, 1 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x20, x16, 834
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x19, x16, 28
li x13, -1 # SDModel boundary_value: integer boundary operand
slliw x16, x13, 26
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f18, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x16, x19, x15
c.li x18, 16
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 8(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x16, x16, 23
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f17, f19, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x13, x15, x16
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x19, x19, 48
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f19, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
bclr x13, x13, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
max x16, x17, x13
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x16, x13, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f16, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x17, x15, -1392
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x15
csrrs x18, fflags, x0
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x20, 15(x8)
li x14, -1 # SDModel boundary_value: integer boundary operand
xori x17, x14, 768
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
clz x20, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4155306462 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1478292287 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f13, f19, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x15, x14
li x19, 0 # SDModel boundary_value: integer boundary operand
srlw x17, x19, x15
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
or x15, x15, x13
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 0(x12)
fminm.s f19, f14, f17
csrrs x15, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x19, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f20, f17, f16, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srli x14, 11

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