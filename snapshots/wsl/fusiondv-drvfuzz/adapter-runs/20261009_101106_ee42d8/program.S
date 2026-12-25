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
li x13, 0x6b4c0c4f7d3a8ad8
li x14, 0xc06cd939cfb01f08
li x15, 0x74c6010b139afe42
li x16, 0x20e5389a0fb73752
li x17, 0x305a27c5c6a1e3e5
li x18, 0x5208c64a5dac6074
li x19, 0x275c7226e8ec1869
li x20, 0x23ea4019dde7b288
li x8, 0x6cbf15aacafbf460
fmv.d.x f13, x8
li x8, 0xaf687fc399283978
fmv.d.x f14, x8
li x8, 0xbfc622372c0a2203
fmv.d.x f15, x8
li x8, 0x8a89a210419ee144
fmv.d.x f16, x8
li x8, 0x898c08bf9f31e300
fmv.d.x f17, x8
li x8, 0xfb7520000df12eed
fmv.d.x f18, x8
li x8, 0xbce8e5d9b770c3d
fmv.d.x f19, x8
li x8, 0x8929a0e9803182d4
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc54a6dba3c1da224
sd x10, 0(x9)
li x10, 0xfcac046f434cd23d
sd x10, 8(x9)
li x10, 0xcb8ba3cc74630fb5
sd x10, 16(x9)
li x10, 0x6ea72a17b1e90121
sd x10, 24(x9)
li x10, 0xf76ba6bff5002242
sd x10, 32(x9)
li x10, 0x73600fa2fc3cff20
sd x10, 40(x9)
li x10, 0x2635b0f1abf454c0
sd x10, 48(x9)
li x10, 0x140a8ac329fd9193
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f16, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
addw x20, x17, x14
li x14, -1 # SDModel boundary_value: integer boundary operand
or x18, x14, x15
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x17, dyn
csrrs x20, fflags, x0
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 3(x9)
csrrs x17, fflags, x0
fence.tso
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 6(x12)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x20, 35
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x13, dyn
csrrs x14, fflags, x0
fence.i
li x15, 0 # SDModel boundary_value: integer boundary operand
add x13, x15, x15
fsgnj.d f13, f18, f18
csrrs x14, fflags, x0
fli.s f20, 256.0
csrrs x15, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 8(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 2581680431885201735
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrc x13, dscratch0, x17
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add x17, x13, x17
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x14, x13, 1
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x13, x17, (x12)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x18, x14, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f15, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f18, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 0(x9)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x14, x14, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f20, f16, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f15, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fleq.d x15, f15, f19
csrrs x15, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 0(sp)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x16, x18, -202
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f16, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 7(x12)
csrrs x16, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x15
csrrs x16, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f14, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x20, x16, (x12)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f15, f19, f16, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f15, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fleq.d x16, f13, f20
csrrs x17, fflags, x0
fli.s f15, 0.875
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f14, f20, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x14, x13
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f13, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 8(sp)
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x14, 0(sp)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x15, x15, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x15, x20, x16
li x15, 0 # SDModel boundary_value: integer boundary operand
minu x15, x15, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.tso
li x11, 2415919041
li x20, 1 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x20, x16, (x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f13, f14, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x15, x20, (x12)
li x16, 0 # SDModel boundary_value: integer boundary operand
sext.b x20, x16
fleq.d x14, f15, f19
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f15, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f17, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fltq.d x14, f15, f14
csrrs x15, fflags, x0
fmadd.s f19, f18, f18, f16, rdn
csrrs x13, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 16(x10)
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x18, rmm
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f16, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
minu x19, x13, x17
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x16, x13
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f19, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x18, 1 # SDModel boundary_value: integer boundary operand
slt x19, x18, x20
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x14, x14, 2003
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x14, 11(x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f16, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f13, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f17, f18, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
sll x19, x17, x18
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x20, x13
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 13(x8)
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 8(x12)
fli.d f16, 8.0
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f17, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x14, 8(sp)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srai x14, 45
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x13, x18, -708
li x18, -1 # SDModel boundary_value: integer boundary operand
maxu x13, x18, x15
li x20, -1420360909535004736
li x20, 0 # SDModel boundary_value: integer boundary operand
csrrw x17, mtval2, x20
fleq.s x14, f15, f19
csrrs x13, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sra x17, x20, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f14, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x15, x13, 57
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f17, f13, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x14, x13, (x10)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x14, x17, x17
li x15, 1 # SDModel boundary_value: integer boundary operand
clz x16, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x14, x13, (x9)
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x14, x13, (x8)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x19, x17, x14
li x16, -1 # SDModel boundary_value: integer boundary operand
mulhu x14, x16, x18
c.li x18, -7
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x16, x19, (x10)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x14, x20, x19
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x18, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f19, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x16
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
add x15, x14, x13
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
xor x20, x16, x15
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x18, x20
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x18, x15, x16
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x19, 1 # SDModel boundary_value: integer boundary operand
sext.b x15, x19
li x14, 1 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x20, x14, (x10)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x19, x19
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x15, x19
fli.d f18, 0x1.0p-8
csrrs x14, fflags, x0
fleq.s x15, f17, f13
csrrs x20, fflags, x0
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 4(x8)
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f14, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x15, x17
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
ctzw x13, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x18, x18, x19
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x17, x17, (x11)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x20, x13, 57
li x13, 0 # SDModel boundary_value: integer boundary operand
clz x13, x13
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x13, 15(x9)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x19, rmm
csrrs x13, fflags, x0
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 4(x9)
csrrs x17, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x17, x15, 1767
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
orc.b x17, x16
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x19, 31
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f14, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.s x14, f13, f16
csrrs x16, fflags, x0
fli.s f19, 0.25
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f14, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
c.addi x17, 4
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f14, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x20, x18
fence.tso
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x19, x20
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x13, x20, x15
li x13, 0 # SDModel boundary_value: integer boundary operand
xor x15, x13, x17
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.aq x15, x19, (x11)
li x12, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x17, 13(x12)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f18, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnj.d f16, f20, f20
csrrs x14, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
srliw x20, x14, 20
li x16, 1 # SDModel boundary_value: integer boundary operand
andi x15, x16, -504
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmaxm.d f14, f14, f17
csrrs x16, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x16, x19, x15
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 16(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x18, x16, (x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2323580314 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1210709810 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f16, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srai x14, x16, 56
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f16, f19, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.s f17, f13, f18
csrrs x17, fflags, x0
fli.s f19, 65536.0
csrrs x17, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x18, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f14, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x19, dyn
csrrs x14, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x17, x17, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f13, f19, f16, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
srai x14, x14, 0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.s f20, 1.5
csrrs x19, fflags, x0
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 2(x8)
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 14(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f13, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmadd.s f16, f13, f13, f14, rdn
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f16, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x15, x13, x20
fleq.d x19, f13, f18
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f14, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 8(x10)
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 15(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f16, f15, f13, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f17, f20, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x20, x13
li x9, 2415919042
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x15, x15, (x9)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
or x13, x16, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fsub.s f16, f16, f16, rne
csrrs x13, fflags, x0
fminm.s f17, f20, f20
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f20, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f18, f19, f17, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x13, x16, 21
csrrci x19, mcause, 15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x20, x13, x20
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x17, x17, x13
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x14, rne
csrrs x16, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
add x20, x16, x15
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x16, x19
fltq.d x13, f17, f19
csrrs x13, fflags, x0
c.li x14, -14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x19, x20
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x15, 16(sp)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x17, 8(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x18, 1 # SDModel boundary_value: integer boundary operand
srl x18, x18, x13
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
or x17, x19, x13
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x15, x20, x20
fnmadd.s f19, f14, f20, f20, rne
csrrs x18, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
srai x14, x17, 34
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 0(x11)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.and x14, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f20, f18, f14, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
fnmsub.d f19, f16, f16, f17, dyn
csrrs x18, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
bexti x16, x18, 57
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x20, dyn
csrrs x13, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x17, x13
li x14, 0 # SDModel boundary_value: integer boundary operand
and x15, x14, x19
li x14, 1 # SDModel boundary_value: integer boundary operand
c.andi x14, -10
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x17, x14, x13
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sub x19, x15, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f19, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f16, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
cpop x20, x18
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x20, x14, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f18, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.li x18, 0
li x15, 1 # SDModel boundary_value: integer boundary operand
xor x16, x15, x20
li x14, -1 # SDModel boundary_value: integer boundary operand
slti x13, x14, -1093
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 0(x11)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w x13, x20, (x10)
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x17, 10(x8)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sra x20, x19, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f14, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.li x13, 16
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x19, x20
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x20, 5(x9)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 0(sp)
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 12(x11)
csrrs x19, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x16, 8(sp)
li x13, -1 # SDModel boundary_value: integer boundary operand
slli x20, x13, 3
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x15
csrrs x17, fflags, x0
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x20, 5(x11)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x16, x14, (x12)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x14, x20
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x20, x17, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f20, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x19, rmm
csrrs x20, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x14, x17, x13
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x14, x20
li x8, 2415919068
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x18, x14, (x8)
li x16, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x16, x13
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x14, x15, x16
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x13, 8(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f18, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x18, x19, x17
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x16, x19, (x10)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x14
csrrs x14, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x14, x17, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f19, f13, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x20, x14, (x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f16, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.s f20, f13, f16
csrrs x19, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x17, dyn
csrrs x20, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x15, 0(x11)
fleq.d x16, f20, f15
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f17, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sext.b x13, x16
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x13, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f15, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f16, f20, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srai x15, 14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f14, f19, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.s f14, f17, f16
csrrs x19, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sra x14, x13, x18
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x18, x20, x13
li x17, 0 # SDModel boundary_value: integer boundary operand
sub x15, x17, x17
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x20, x19
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x14, x14, x17
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x14, x18, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 7938502296965212646
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x17, mtval2, x13
li x17, 0 # SDModel boundary_value: integer boundary operand
minu x17, x17, x17
li x12, 2415919072
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x16, x13, (x12)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x18, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f18, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919049
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x16, x19, (x10)
li x16, 0 # SDModel boundary_value: integer boundary operand
bset x17, x16, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f16, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x16, x14, x17
fmaxm.s f20, f16, f16
csrrs x17, fflags, x0
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x13
csrrs x19, fflags, x0
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x18, 3(x12)
fsgnj.s f13, f15, f15
csrrs x20, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x13, x13
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
bext x16, x14, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f17, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x18, rdn
csrrs x15, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
zext.h x13, x16
fence.i
li x11, 2415919038
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x14, x17, (x11)
fmadd.d f18, f17, f17, f17, rup
csrrs x16, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 8(sp)
li x10, 2415919045
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x18, x20, (x10)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x13, x14
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x19, x16, x18
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add x16, x13, x19
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
addi x17, x14, 1536
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f16, f19, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x17, 38
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x16, x16, x14
li x17, 0 # SDModel boundary_value: integer boundary operand
cpop x14, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f16, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x18
csrrs x17, fflags, x0
fminm.d f20, f16, f15
csrrs x14, fflags, x0
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 5868566165408049742 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 5246317473790190008 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f16, f13, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x14, dyn
csrrs x13, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x18, x18
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x19, x18, 2
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x16, 4(sp)
fltq.d x14, f19, f18
csrrs x19, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x17, 8(sp)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w x17, x15, (x10)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
srai x16, x18, 62
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 12(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f20, f15, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x18, x16, x14
li x15, -1 # SDModel boundary_value: integer boundary operand
bexti x20, x15, 52
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
min x13, x15, x16
li x11, 2415919044
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x16, x18, (x11)
li x16, -1 # SDModel boundary_value: integer boundary operand
slli x16, x16, 29
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x15
csrrs x15, fflags, x0
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x20, x18, x18
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x13, x13, x15
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x18, x19, 9
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x16, x17, x18
c.ebreak
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 16(x10)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x17, rne
csrrs x15, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x20, x20, (x11)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x19, x18, x13
li x20, 0 # SDModel boundary_value: integer boundary operand
addi x15, x20, 1272
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x14, x17
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x18, x14, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f17, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
mul x14, x13, x13
li x11, 2415919051
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x19, x14, (x11)
li x14, 0 # SDModel boundary_value: integer boundary operand
bclri x18, x14, 22
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f20, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x13, 0 # SDModel boundary_value: integer boundary operand
mulw x14, x13, x14
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x14, x16, x13
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x19, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4383415721143022168 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f15, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x14, x13
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x13, x20, 439
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f20, f14, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f20, f17, f15, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
c.addi x17, -13
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sll x13, x17, x18
fence.i
li x20, 1 # SDModel boundary_value: integer boundary operand
srl x14, x20, x19
li x15, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x15, x13
fmadd.s f15, f19, f15, f15, rdn
csrrs x16, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 16(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f13, f18, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x14, x20, 5
li x15, 1 # SDModel boundary_value: integer boundary operand
and x16, x15, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f19, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x19, 12(x8)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
addi x16, x13, -363
fli.s f17, 1.25
csrrs x20, fflags, x0
li x11, 2415919060
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x14, x16, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f20, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmaxm.d f14, f16, f15
csrrs x17, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 0(x9)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x15, 4
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f19, f14, f16, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f19, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x19, x19
li x14, -1 # SDModel boundary_value: integer boundary operand
srli x16, x14, 37
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x18, x20, x13
li x13, 1 # SDModel boundary_value: integer boundary operand
slti x16, x13, -843
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f14, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.s f17, f13, f15
csrrs x15, fflags, x0
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srli x15, 56
li x16, -1 # SDModel boundary_value: integer boundary operand
ctz x18, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f15, f20, f19, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f19, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x18, x17, x16
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x16, x15, x20
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x19, rdn
csrrs x17, fflags, x0
fence iow, iw
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x13, x18, 26
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x14, x20, 1896
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f13, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x15, 15(x12)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x14, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f13, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
andi x13, x13, 1046
li x13, 1 # SDModel boundary_value: integer boundary operand
slti x19, x13, -446
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x14, x13
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.aq x15, x13, (x9)
fence.tso
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x15, x19, -778
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x14, x16
fence io, rw
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x18, x20, -676
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x15, 0(x8)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x17, x14, 833
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f19, f20, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f13, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x17, x15, x18
li x18, 1 # SDModel boundary_value: integer boundary operand
sra x16, x18, x18
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x13, x14, x18
li x19, 0 # SDModel boundary_value: integer boundary operand
sltu x19, x19, x19
li x15, 1 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
c.nop
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
max x18, x18, x13
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x13, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x16, x20, (x8)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x14, x16, x18
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x18, x14, x14
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x17, rtz
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x13, 28
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 4(x8)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
bclr x18, x14, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fli.s f17, 32768.0
csrrs x17, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
clz x19, x20
li x16, 1 # SDModel boundary_value: integer boundary operand
andi x19, x16, 1223
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x20, rne
csrrs x19, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x13, x19
li x17, 1 # SDModel boundary_value: integer boundary operand
maxu x14, x17, x16
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x13, x16, 22
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x14, dyn
csrrs x19, fflags, x0
c.li x17, 24
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x13, x18, 12
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 5(x11)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x16, x16, (x9)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x13, x16, 12
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x14, x18
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x15, x19, x18
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x15, rne
csrrs x14, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x15, x13, x19
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
xor x15, x19, x17
li x15, 0 # SDModel boundary_value: integer boundary operand
srliw x13, x15, 14
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x20, x16, -318
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x20, x20, 1
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 5(x11)
csrrs x20, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
mul x18, x17, x14
fnmsub.d f18, f13, f13, f14, rtz
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f17, f19, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x20, x14, (x10)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x13, x14, x14
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x14, 18
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 3(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f14, f20, f19, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
mul x13, x16, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f14, f13, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x15, x14, x16
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x18, x17, -1275
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x14, x15, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f13, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x17, x20
fence.i
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x16, dyn
csrrs x19, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x18, x14, (x9)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
srai x15, x13, 60
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x19, x14
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x14, 14(x9)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
slli x17, x17, 41
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x19, rdn
csrrs x18, fflags, x0
fle.d x20, f15, f15
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919036
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x15, x20, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x19, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f15, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x17, x19, (x9)
fmaxm.s f19, f16, f19
csrrs x16, fflags, x0
li x11, 2415919064
li x13, -1 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x13, x17, (x11)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x14, x20, (x12)
li x20, -1 # SDModel boundary_value: integer boundary operand
c.mv x19, x20
c.lui x16, 0xfffe6
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f19, f13, f14, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.rl x18, x19, (x11)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x18, x16, (x10)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binvi x15, x14, 47
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x17, rup
csrrs x18, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x20, x16, 43
li x19, 1 # SDModel boundary_value: integer boundary operand
xor x15, x19, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f13, f20, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 11(x12)
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x18, x13
fleq.d x15, f16, f14
csrrs x13, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x15, x17, x13
fence.i
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x16
csrrs x19, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x17, x13, x15
li x20, 1 # SDModel boundary_value: integer boundary operand
sub x19, x20, x15
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 12(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f18, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x15, 0(x11)
li x16, -1 # SDModel boundary_value: integer boundary operand
c.add x15, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 6862335783770395643 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4358424132151937868 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f14, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x20, x17, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f14, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x19, x18, 11
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x17, x14
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
subw x16, x13, x17
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srl x14, x16, x16
li x11, 2415919043
li x18, 0 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x18, x16, (x11)
li x13, 0 # SDModel boundary_value: integer boundary operand
srai x16, x13, 6
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x13, x18, (x9)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x15, 6(x8)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srli x20, x20, 56
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
bset x13, x17, x13
fence.i
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f18, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x16, x15, (x10)
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x15, dyn
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sub x18, x15, x20
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x14, x16, x16
fence io, i
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x17, x15, x19
li x20, -1 # SDModel boundary_value: integer boundary operand
orc.b x13, x20
li x11, 2415919052
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x20, x19, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f13, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x20, x16, (x9)
lui x19, 974848
li x14, 0 # SDModel boundary_value: integer boundary operand
add x19, x14, x16
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x18, rmm
csrrs x16, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.aq x19, x20, (x10)
fence.i
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x16, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 202387260 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1240971622 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f17, f14, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x16, x14
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 12(x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f20, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919063
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x14, x18, (x11)
lui x14, 0
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 9(x12)
fli.d f20, 0x1.0p-7
csrrs x20, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x14, x17
c.li x20, 31
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x20, 16(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x13, dyn
csrrs x14, fflags, x0
fmadd.d f17, f17, f16, f16, rmm
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f15, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x14, x17, (x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f15, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 0(x9)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x15, x20, x16
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x17
csrrs x15, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x16, x18, x17
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x17, 8(sp)
fence.i
c.ebreak
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
max x19, x17, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f16, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x13, x16, x14
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x13, rne
csrrs x19, fflags, x0
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 9(x12)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x15, x16, x16
li x15, 0 # SDModel boundary_value: integer boundary operand
c.addiw x15, -14
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x15, x13, (x11)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x19, x17, 706
li x8, 2415919062
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x18, x16, (x8)
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x16, x16
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x19, 51
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f19, 6(x10)
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f15, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
cpop x16, x15
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f15, f18, f14, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x19, 1 # SDModel boundary_value: integer boundary operand
sraw x15, x19, x16
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x15, x17, x15
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 14(x9)
csrrs x15, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
bexti x16, x19, 18
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x17, x19, (x11)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x19, x19, (x9)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x20, x17, x20
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x20, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f18, f16, f19, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f13, 4(x9)
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f20, f13, f20, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x13, x13
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mul x16, x20, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f16, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.tso
li x13, 0 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
fmaxm.d f14, f17, f15
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srai x14, 63
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f14, f17, f18, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f13, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x20, x15, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f16, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919067
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x15, x16, (x8)
li x20, -1 # SDModel boundary_value: integer boundary operand
clzw x14, x20
li x14, 1 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 12(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x13, x18, x14
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x20, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f19, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
c.mv x13, x16
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 1(x9)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
andi x20, x19, 1620
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 8(x9)
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f18, f15, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x17, -1 # SDModel boundary_value: integer boundary operand
addi x16, x17, -397
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x20, 2(x12)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
div x20, x15, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f20, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f17, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x19, 8(x12)
li x20, -1 # SDModel boundary_value: integer boundary operand
cpop x16, x20
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x17, 4(sp)
li x20, 0 # SDModel boundary_value: integer boundary operand
ori x17, x20, 573
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
bext x14, x18, x16
li x19, 0 # SDModel boundary_value: integer boundary operand
srli x15, x19, 47
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f20, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f18, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 16(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0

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