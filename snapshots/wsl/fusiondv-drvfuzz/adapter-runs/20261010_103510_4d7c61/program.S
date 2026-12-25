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
li x13, 0xb89f0233f486a5ec
li x14, 0x585f9caa3c3bbb35
li x15, 0x6b7cb86c9d4c6b32
li x16, 0xbb4a3122baa73779
li x17, 0x33b1f1e32f2ae085
li x18, 0x791117c514415c01
li x19, 0x32dcced8f7897333
li x20, 0x6bc6669d29bd09b5
li x8, 0x930ecd48d86ad439
fmv.d.x f13, x8
li x8, 0xe308b5085e56cf2d
fmv.d.x f14, x8
li x8, 0x7a1157d9904572f7
fmv.d.x f15, x8
li x8, 0xc418b0b41a021144
fmv.d.x f16, x8
li x8, 0x41f7456279434c61
fmv.d.x f17, x8
li x8, 0x429a26dfed04d8a0
fmv.d.x f18, x8
li x8, 0xfd74b2093456b278
fmv.d.x f19, x8
li x8, 0xf424c595fcda3a19
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xec2f0a7ec036a78c
sd x10, 0(x9)
li x10, 0xc2594bc491a97094
sd x10, 8(x9)
li x10, 0xb07aef395379de7c
sd x10, 16(x9)
li x10, 0x351e77c158b44536
sd x10, 24(x9)
li x10, 0x24862a726ab74e0c
sd x10, 32(x9)
li x10, 0x99022ef55e238f68
sd x10, 40(x9)
li x10, 0xc911d1d7906248db
sd x10, 48(x9)
li x10, 0xab27ecba164b0299
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x17, x17
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x18, x13, (x10)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x17, rne
csrrs x14, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.addiw x14, -13
li x13, 1 # SDModel boundary_value: integer boundary operand
bclr x19, x13, x18
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x20, x18, x13
fence.i
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 8(x12)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x18, x19, 32
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f18, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x13, x18, (x10)
fence.i
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
andi x17, x20, -793
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x14, -10
fltq.d x15, f20, f19
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x14, x16, (x10)
li x10, 2415919038
li x19, 1 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x19, x14, (x10)
fsgnj.s f13, f17, f17
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f19, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x19, x15, x20
fsgnjn.s f15, f16, f16
csrrs x15, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x14, x13, 63
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f14, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x15, x19, x16
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f17, 8(x10)
csrrs x16, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x14, x13, x14
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x18, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x19, x17
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 12(x10)
li x12, 2415919060
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x13, x13, (x12)
li x16, 1 # SDModel boundary_value: integer boundary operand
bclr x17, x16, x17
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x20, rup
csrrs x17, fflags, x0
fence.i
fnmadd.s f17, f17, f17, f16, rtz
csrrs x20, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x16, x14
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x13, x17, x13
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x17, x19
li x20, 0 # SDModel boundary_value: integer boundary operand
sll x18, x20, x17
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x13, x15, x13
li x13, -1 # SDModel boundary_value: integer boundary operand
addw x13, x13, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x14, x15, x20
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f16, 14(x11)
csrrs x19, fflags, x0
fminm.d f17, f14, f16
csrrs x19, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x15, x19, x18
li x17, 0 # SDModel boundary_value: integer boundary operand
orc.b x18, x17
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 8(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
srlw x13, x17, x18
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x14, x19, x14
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x16, x16, x18
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 16(sp)
li x16, 0 # SDModel boundary_value: integer boundary operand
sub x14, x16, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f18, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 3931750365 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f15, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmaxm.d f17, f14, f20
csrrs x17, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x15, x15, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f20, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 12(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f16, f20, f15, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x16, x16, x14
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x16, 2(x8)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x16
csrrs x18, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f19, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x16, -1 # SDModel boundary_value: integer boundary operand
srai x19, x16, 45
fmin.d f20, f15, f15
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f17, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x14, x16, x19
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x15, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f19, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x13
csrrs x20, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
cpopw x20, x19
li x20, 0 # SDModel boundary_value: integer boundary operand
bext x20, x20, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f18, f14, f19, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x15, x13, 39
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f14, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x17, x13, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x17, x14, 28
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x19, x15, -1597
csrrci x14, dcsr, 30
li x10, 2415919041
li x16, 0 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x16, x17, (x10)
fminm.s f15, f20, f17
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x13, x18, (x10)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x18, x17, (x12)
fence.i
li x19, 1 # SDModel boundary_value: integer boundary operand
minu x19, x19, x15
fsgnjx.s f19, f18, f18
csrrs x16, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x13, x14, x15
fleq.s x13, f13, f14
csrrs x13, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x14, x13
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x13, x14, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f13, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 5(x10)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x20, x15, 11
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x16, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f18, f20, f14, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
slli.uw x16, x20, 43
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x17, x16, 26
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f14, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f13, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f13, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fminm.s f17, f18, f13
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f19, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
c.addiw x16, 2
li x10, 2415919042
li x14, -1 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x14, x18, (x10)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sll x16, x17, x16
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x20, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f16, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
srliw x15, x18, 30
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 3(x9)
li x13, 0 # SDModel boundary_value: integer boundary operand
sh3add x20, x13, x13
li x13, 74
li x13, 1 # SDModel boundary_value: integer boundary operand
csrrc x16, fcsr, x13
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x20, x13, x14
fli.d f14, 32768.0
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f19, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x16, 12(x12)
fmaxm.s f16, f15, f20
csrrs x13, fflags, x0
c.li x14, 31
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f14, f17, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x14, -7
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x13, x16, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x19, 4(x10)
fmaxm.d f16, f18, f13
csrrs x19, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x15, x16, (x10)
fence.tso
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x16, 24
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x16, x14, (x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmsub.s f17, f20, f19, f19, dyn
csrrs x13, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x16, rdn
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f17, f13, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f20, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x17, x16
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sll x20, x13, x17
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x17, x17, 23
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x15, x14
c.nop
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f16, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f13, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sllw x15, x19, x15
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x13, x13, 40
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x19, x17, x17
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 8(sp)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclri x16, x14, 15
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 16(x10)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x16
csrrs x15, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x17, x13, x16
fmaxm.d f18, f14, f13
csrrs x17, fflags, x0
fnmsub.s f13, f15, f15, f20, dyn
csrrs x18, fflags, x0
c.nop
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sra x18, x13, x13
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x20, x13, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f15, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
slti x14, x13, -1156
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpop x17, x15
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x13, x13, -305
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f20, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f19, f14, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w x16, x16, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f17, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f19, f20, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f19, f14, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmsub.s f16, f13, f13, f14, rne
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x14, rne
csrrs x20, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x14, -25
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x20, x20, (x12)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addiw x15, 9
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bset x14, x13, x18
li x16, 0 # SDModel boundary_value: integer boundary operand
add.uw x18, x16, x13
fmaxm.s f13, f13, f20
csrrs x17, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x8)
fadd.d f16, f13, f13, rmm
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f17, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x14, x19, -777
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x16, x14, x18
fmul.d f16, f13, f13, rne
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f19, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sltiu x20, x19, -1863
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sra x17, x16, x17
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x20, 14(x12)
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x20, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f14, f19, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x17, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f13, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add x16, x15, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f14, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919034
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x15, x20, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f18, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x14, x16
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x20, dyn
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f17, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctzw x20, x20
li x19, 1 # SDModel boundary_value: integer boundary operand
sraiw x20, x19, 4
fsgnjx.d f13, f20, f20
csrrs x14, fflags, x0
csrrwi x20, dcsr, 29
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x16, x13, (x10)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x19, 21
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x20
csrrs x14, fflags, x0
li x10, 2415919069
li x15, 0 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x15, x19, (x10)
li x13, -1 # SDModel boundary_value: integer boundary operand
clz x17, x13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x16, x15, -225
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 0(sp)
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 16(x11)
fleq.d x16, f19, f15
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f13, f18, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x15, x13
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
bext x17, x19, x16
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x19, x15, -1110
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f17, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f19, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
addw x13, x16, x15
li x8, 2415919043
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x14, x17, (x8)
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 4(sp)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x15, x18
li x13, -1 # SDModel boundary_value: integer boundary operand
c.and x13, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
lui x15, 61440
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 4(x11)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sra x13, x16, x18
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x18, x19, (x9)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x20, x20, x15
li x15, -1 # SDModel boundary_value: integer boundary operand
bexti x15, x15, 35
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x15
csrrs x16, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x18, x17, x18
fltq.d x20, f17, f14
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f20, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f20, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x20, x17
li x17, 1 # SDModel boundary_value: integer boundary operand
mulw x15, x17, x13
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x19, x15, (x9)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x17, x15, (x12)
fmaxm.s f20, f14, f20
csrrs x19, fflags, x0
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x20, 3(x12)
li x16, 0 # SDModel boundary_value: integer boundary operand
subw x16, x16, x20
csrrsi x19, cycle, 1
fnmsub.d f17, f15, f15, f20, dyn
csrrs x19, fflags, x0
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x13, 4(sp)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x13, x19
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x18, x17
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x16, 0(x12)
fminm.d f13, f20, f16
csrrs x19, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sltiu x17, x15, 1189
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x19, x16
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x20, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f17, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x13, x14
li x16, 0 # SDModel boundary_value: integer boundary operand
ctz x20, x16
fmax.s f13, f17, f17
csrrs x13, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x9)
c.lui x13, 0x1f
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f14, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fnmadd.s f14, f14, f14, f19, rdn
csrrs x16, fflags, x0
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 9(x11)
csrrs x14, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
sra x20, x14, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
slli x14, x14, 8
li x15, 2464104602579186613
li x15, 1 # SDModel boundary_value: integer boundary operand
csrrs x16, cycle, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mul x18, x13, x16
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x14, 23
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x15, rdn
csrrs x17, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x19, x16, (x11)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x20, x15, 1746
li x20, 0 # SDModel boundary_value: integer boundary operand
cpopw x16, x20
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x13, x19, 49
feq.d x18, f18, f18
csrrs x15, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x15, x16
fence.i
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x20, 13(x8)
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmul.s f13, f19, f19, rdn
csrrs x18, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.aq x17, x16, (x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f19, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f16, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x19, dyn
csrrs x18, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 0(x11)
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f20, 6(x9)
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f17, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.ebreak
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x18, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f15, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
binvi x14, x20, 13
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x13, x15, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f19, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.ebreak
li x17, 0 # SDModel boundary_value: integer boundary operand
clz x14, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f17, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x20, x19, (x10)
li x17, 1 # SDModel boundary_value: integer boundary operand
mulh x13, x17, x14
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sra x13, x20, x14
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 5(x10)
csrrs x20, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
c.mv x14, x16
fence.i
fence w, io
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x17
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x13, x20
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x19, x19
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 16(sp)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x14, x20, 26
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sll x16, x16, x18
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x19, x14, -446
fnmsub.s f17, f18, f18, f16, rdn
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1698360364 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4013722891 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f17, f14, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x17, x15
li x16, 1 # SDModel boundary_value: integer boundary operand
c.add x16, x16
csrrci x19, mcause, 18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f14, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f17, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x20, x17, (x8)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x20, x13
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x18, x13
li x18, 1 # SDModel boundary_value: integer boundary operand
srliw x13, x18, 11
fli.d f14, min
csrrs x19, fflags, x0
li x9, 2415919040
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x15, x18, (x9)
li x15, -1 # SDModel boundary_value: integer boundary operand
slli x14, x15, 48
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 11(x9)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x13, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f17, f13, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.d f17, f16, f20
csrrs x16, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f20, f15, f18, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f19, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
andi x18, x13, 527
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x14, x15
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x19, x13
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x15, x16, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f16, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x13, x20
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x16, dyn
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f16, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x18, x15, (x11)
fleq.s x14, f19, f20
csrrs x18, fflags, x0
fence.tso
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
xori x19, x20, -1671
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x18, x15, 57
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x18, rdn
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f13, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 8(sp)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x15, x16, 3
li x20, 1 # SDModel boundary_value: integer boundary operand
cpop x20, x20
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x15, x15
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add.uw x19, x17, x19
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x19, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f13, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f20, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.lui x18, 0xfffed
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x20, 16(x8)
li x14, -1 # SDModel boundary_value: integer boundary operand
binv x18, x14, x13
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x17, x17, 21
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x16, 6(x12)
fmaxm.d f13, f15, f13
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3723192251 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 3504758911 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f17, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
andi x19, x20, 511
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f19, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fminm.d f13, f17, f15
csrrs x14, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x19, x19, x13
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x18
csrrs x19, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x20, x14, (x8)
li x19, -1 # SDModel boundary_value: integer boundary operand
c.mv x20, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f13, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 7(x11)
csrrs x15, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x14, x13, (x11)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x17, x18, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f20, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
binv x15, x16, x13
fltq.d x16, f14, f17
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f15, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x16, x17, x16
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x18, x16
li x19, 0 # SDModel boundary_value: integer boundary operand
srlw x16, x19, x18
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 16(x10)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x18, x13, -34
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x16, 4(x11)
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 16(x8)
csrrs x16, fflags, x0
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x13, 9(x10)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
clzw x16, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f20, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f17, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x17, x16, 51
fminm.d f20, f17, f20
csrrs x19, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x15, x13, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f20, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sltu x19, x19, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f13, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
fence.i
c.ebreak
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x13, rtz
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x14, x17
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x15, x16, x13
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x16, x13, x14
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 16(x8)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x13, x18
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
bclr x15, x15, x19
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x14, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f17, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x20, x18, (x8)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.rl x19, x14, (x10)
li x15, 1 # SDModel boundary_value: integer boundary operand
sh1add x18, x15, x17
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x13, x19, x13
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.aq x14, x19, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x8)
li x13, 1 # SDModel boundary_value: integer boundary operand
sext.b x18, x13
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x20, rmm
csrrs x16, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sraiw x17, x19, 7
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 4(x8)
li x16, 0 # SDModel boundary_value: integer boundary operand
slti x17, x16, -1932
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x13, -25
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sll x18, x13, x17
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x18, x18, 364
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 15(x11)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 16(sp)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x15, x13, (x10)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x18, x17
li x19, 1 # SDModel boundary_value: integer boundary operand
ori x20, x19, 476
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -4885712559656259127 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4713363932856431780 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f18, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f13, f15, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.rl x18, x20, (x12)
fminm.d f17, f20, f20
csrrs x14, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x16, x15
fltq.s x16, f13, f15
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x16, x13
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x13, x20
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.aq x16, x15, (x10)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x17, x13, 61
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f13, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x14, x19, x14
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 15(x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f13, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x18, x19, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f16, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fleq.d x15, f19, f13
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -8110379143977830253 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -5083420306574530250 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f14, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x20, x18, (x12)
li x19, 0 # SDModel boundary_value: integer boundary operand
ori x15, x19, 1325
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x20, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f18, f14, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
ori x14, x14, -138
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f14, f19, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 21
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x19, fflags, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x19, x20, (x8)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x17, x14, x16
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x13, x13, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x20, x13, (x10)
fminm.d f16, f13, f13
csrrs x19, fflags, x0
li x14, -5462979057788076854
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrw x19, mscratch, x14
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x13, x14, x18
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
bext x20, x14, x20
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x14, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f14, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x16, x18, (x11)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 0(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f16, f20, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x19, x18, 31
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f15, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 0(sp)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x19, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f13, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fli.s f13, 8.0
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
mulh x17, x18, x16
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x17, x19
fltq.d x17, f17, f15
csrrs x14, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
cpop x18, x16
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x13, x13
li x16, 1 # SDModel boundary_value: integer boundary operand
max x13, x16, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f15, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f18, 9(x8)
csrrs x13, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
minu x15, x20, x14
fli.s f17, inf
csrrs x19, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x18, x19
c.li x19, 10
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x20, x13
fsgnj.d f16, f20, f20
csrrs x18, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x14, x13, -1057
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
or x18, x16, x16
fence.i
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f18, f15, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x16, x20
li x18, 0 # SDModel boundary_value: integer boundary operand
addiw x17, x18, 411
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x19, x17
li x17, 0 # SDModel boundary_value: integer boundary operand
c.addi x17, -29
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x14, x18, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f13, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x17, x16, x15
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x20, x13, 1
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x20, x18, x17
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x18, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f14, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x16, x19
fence.i
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x13, 11(x12)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x17, x19, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f17, f14, f20, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
or x15, x18, x16
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x17, x13, 30
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f16, f15, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f16, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.ebreak
fnmsub.s f15, f15, f15, f17, rtz
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
slliw x13, x18, 20
li x20, 1 # SDModel boundary_value: integer boundary operand
slti x19, x20, -1357
fence.i
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x19, x16, x20
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 16(x9)
fence.i
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 16(x8)
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.s x16, f14, f19
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x18, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f15, f18, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 2(x8)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binv x19, x15, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f14, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mul x19, x15, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x16, x14, (x9)
li x16, 1 # SDModel boundary_value: integer boundary operand
sub x15, x16, x15
li x8, 2415919043
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x17, x15, (x8)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x18, 16(sp)
c.ebreak
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x13, 44
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f15, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x15, x18, x16
li x12, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f19, 6(x12)
csrrs x18, fflags, x0
fminm.d f17, f18, f15
csrrs x17, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x17, x20
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
li x20, 1 # SDModel boundary_value: integer boundary operand
c.add x14, x20
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x15, -1 # SDModel boundary_value: integer boundary operand
cpopw x17, x15
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x15, x19, 6
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 0(sp)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x20, x14, 23
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x17, x16, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x15, x14, (x9)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x19, x17, x14
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x19, x16, 9
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x20, 2(x11)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x19, x13, 57
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x18, 19
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x20, 8(sp)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f19, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x13, 4(sp)
fence io, i
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x14, x14, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f15, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 9(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f20, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnjn.d f16, f17, f17
csrrs x20, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x20, x18, (x9)
c.lui x19, 0xffffa
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f16, f19, f20, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
slli x14, x19, 25
li x13, -1 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x13, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f13, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
mulw x17, x13, x15
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x18, x17, x16
li x17, 0 # SDModel boundary_value: integer boundary operand
bext x16, x17, x15
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x15, x18, 891
li x18, 1 # SDModel boundary_value: integer boundary operand
sext.h x13, x18
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f20, 9(x9)
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x14, 29
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f14, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f20, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f20, f15, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x18, x19, 3
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x20, x20, (x11)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x18, x19, -732
fmaxm.d f18, f20, f15
csrrs x19, fflags, x0
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 5(x10)
csrrs x19, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
mul x13, x16, x16
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x13, x16
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 5(x10)
fence.i
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x12, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 13(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f17, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmaxm.s f16, f16, f17
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x13, x13, x13
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w x19, x20, (x12)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x15, x17, (x10)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f13, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 8(x11)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binvi x15, x14, 62
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x13, 52
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x20, x16, 31
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f13, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 4(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f13, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f16, f20, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x16, x15, x18
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x17, x17
li x16, 0 # SDModel boundary_value: integer boundary operand
orc.b x20, x16
li x19, -1 # SDModel boundary_value: integer boundary operand
cpopw x19, x19
li x20, 1 # SDModel boundary_value: integer boundary operand
mulh x19, x20, x15
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x20, x17, x14
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 5(x11)
csrrs x16, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sltu x13, x16, x19
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x15, x18, x17
li x11, 2415919061
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x13, x13, (x11)
li x10, 2415919050
li x16, 1 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x16, x13, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f20, f14, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x9)
lui x14, 892928
fmsub.s f17, f13, f15, f15, dyn
csrrs x16, fflags, x0
fence.i
li x15, -7300785827546761115
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x15, time, x15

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