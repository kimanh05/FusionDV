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
li x13, 0xb4f2ad48b136c534
li x14, 0xc091bbaa3c5dde0a
li x15, 0x6b81e41aa6a5de89
li x16, 0x5d1fe7aa1b283277
li x17, 0x6810700c4f04f57
li x18, 0xf591ede299b18ce4
li x19, 0x971e32f9b7c03ff7
li x20, 0x6730a4a32b5fe60a
li x8, 0x1a109c3817c9341
fmv.d.x f13, x8
li x8, 0xa8f930c0d0e961de
fmv.d.x f14, x8
li x8, 0x3211f9f09a93089a
fmv.d.x f15, x8
li x8, 0x95a82c22e7207911
fmv.d.x f16, x8
li x8, 0x597e1f2733b53545
fmv.d.x f17, x8
li x8, 0xe7eaacc0cba1fca3
fmv.d.x f18, x8
li x8, 0x2aadc8f411a89395
fmv.d.x f19, x8
li x8, 0x4ffeb26425012741
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x151a1d25ad325148
sd x10, 0(x9)
li x10, 0xc156cbec801c29df
sd x10, 8(x9)
li x10, 0xf02de5773464c76
sd x10, 16(x9)
li x10, 0x1d389ab24d4df3d1
sd x10, 24(x9)
li x10, 0x76188ad13632c0f1
sd x10, 32(x9)
li x10, 0x49db6f4d38841a50
sd x10, 40(x9)
li x10, 0x264af16fb7709b0
sd x10, 48(x9)
li x10, 0x57b192c5b119a9e2
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x13, x19
fli.s f14, 128.0
csrrs x15, fflags, x0
srl x15, x20, x16
li x8, 2415919058
sd x16, 13(x8)
froundnx.s f16, f20, dyn
csrrs x16, fflags, x0
fcvt.lu.d x19, f17, dyn
csrrs x14, fflags, x0
fminm.s f17, f18, f19
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
sraw x13, x16, x14
li x2, 2415919036
c.sdsp x14, 0(sp)
froundnx.s f17, f15, rmm
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
ori x14, x18, 418
fminm.s f19, f19, f16
csrrs x13, fflags, x0
froundnx.d f18, f13, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f16, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
ori x19, x14, 1591
ori x19, x18, 1044
fsgnj.s f20, f15, f13
csrrs x20, fflags, x0
fence.i
li x10, 2415919064
fld f16, 7(x10)
csrrs x16, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.and x14, x14
li x13, -1 # SDModel boundary_value: integer boundary operand
mul x16, x13, x15
li x9, 2415919047
amoand.w.aq x20, x19, (x9)
fcvt.lu.s x20, f13, dyn
csrrs x19, fflags, x0
fmul.d f16, f20, f18, dyn
csrrs x13, fflags, x0
sraiw x18, x19, 13
fleq.d x20, f14, f15
csrrs x14, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srai x14, 5
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f13, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.wu.d x20, f14, dyn
csrrs x19, fflags, x0
li x10, 2415919037
amoadd.d.aqrl x18, x17, (x10)
add.uw x14, x14, x19
li x19, 1 # SDModel boundary_value: integer boundary operand
ctzw x20, x19
addiw x15, x20, -1643
li x20, 1 # SDModel boundary_value: integer boundary operand
srl x17, x20, x13
fence.i
li x9, 2415919063
amoand.w.aqrl x17, x18, (x9)
subw x19, x20, x14
c.li x13, 27
fence.i
li x12, 2415919054
c.ld x15, 0(x12)
fcvt.l.d x15, f16, rmm
csrrs x15, fflags, x0
li x14, 51
csrrw x13, fcsr, x14
sh1add x13, x14, x20
c.addiw x16, -14
mulhu x14, x20, x14
fmsub.d f19, f18, f20, f18, rne
csrrs x17, fflags, x0
fmv.d.x f15, x17
csrrs x20, fflags, x0
remw x20, x19, x18
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x17, rup
csrrs x15, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x13, x18, (x10)
li x8, 2415919063
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x18, x13, (x8)
fnmadd.d f18, f15, f16, f16, rdn
csrrs x15, fflags, x0
divu x15, x15, x18
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x14
csrrs x14, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x17, x16, 34
bclr x15, x14, x20
fmsub.d f19, f20, f13, f13, dyn
csrrs x18, fflags, x0
fence.i
fdiv.s f14, f15, f18, dyn
csrrs x16, fflags, x0
min x13, x18, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f17, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
lui x15, 118784
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x17, x13
fence.i
min x13, x16, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
fcvt.d.s f15, f15
csrrs x13, fflags, x0
li x9, 2415919051
amoand.w x16, x16, (x9)
fence.tso
fadd.d f20, f14, f15, rne
csrrs x17, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
slt x17, x19, x16
fence.i
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x15
csrrs x20, fflags, x0
fmin.s f14, f14, f20
csrrs x14, fflags, x0
fadd.s f14, f14, f16, dyn
csrrs x16, fflags, x0
xori x16, x17, 1323
fleq.d x20, f14, f18
csrrs x14, fflags, x0
fence.i
sh3add.uw x18, x20, x19
sraw x19, x17, x18
fcvt.lu.d x14, f15, dyn
csrrs x13, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x20, x14, (x12)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x15, x14, x18
addw x20, x18, x17
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x17, x20
fli.s f16, 0x1.0p-4
csrrs x19, fflags, x0
fsgnj.s f13, f20, f16
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.andi x14, -3
fmul.d f14, f19, f20, rne
csrrs x18, fflags, x0
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 11(x12)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x16, x14
fsgnjn.d f20, f15, f15
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x15, x14, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f18, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x15, x15, x19
fmaxm.s f16, f15, f14
csrrs x15, fflags, x0
fsgnjx.d f18, f13, f13
csrrs x13, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x14, x16, x18
fnmadd.s f18, f15, f17, f17, dyn
csrrs x19, fflags, x0
li x11, 2415919051
c.lw x14, 8(x11)
li x2, 2415919039
c.ldsp x17, 8(sp)
li x15, -1 # SDModel boundary_value: integer boundary operand
bclri x15, x15, 23
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.lui x18, 0x1
mulhsu x13, x19, x13
fsub.d f13, f17, f13, dyn
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
bset x13, x14, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f20, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x18
csrrs x13, fflags, x0
feq.d x14, f20, f16
csrrs x20, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
slti x20, x18, -76
li x8, 2415919034
amoxor.w.aq x16, x16, (x8)
li x15, 273106496651984944
csrrs x14, cycle, x15
c.lui x13, 0xffffc
and x14, x13, x16
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f13, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f13, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
add x20, x13, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919062
amominu.d.rl x16, x16, (x10)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x17, x18, x14
fence.i
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f19, 0(x12)
csrrs x19, fflags, x0
subw x14, x14, x15
fltq.s x19, f18, f20
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f19, f17, f19, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.and x14, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f17, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x14, x15, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 123502449494645620 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -3223843683328826736 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f14, f15, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmadd.s f17, f19, f15, f15, rup
csrrs x14, fflags, x0
li x11, 2415919051
sd x15, 10(x11)
li x16, 0 # SDModel boundary_value: integer boundary operand
c.addiw x16, 11
li x20, 1 # SDModel boundary_value: integer boundary operand
c.mv x15, x20
c.subw x13, x13
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x17, x15, 2
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x13, x13, (x11)
li x19, -8810196965219179492
csrrw x20, dscratch1, x19
li x8, 2415919052
amomin.w.rl x16, x19, (x8)
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f17, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919055
lb x18, 16(x8)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x18, rne
csrrs x19, fflags, x0
bset x18, x19, x16
li x17, 1 # SDModel boundary_value: integer boundary operand
cpop x20, x17
fcvt.w.s x19, f17, rne
csrrs x18, fflags, x0
fcvt.wu.s x16, f18, dyn
csrrs x19, fflags, x0
ori x17, x20, -1719
li x12, 2415919062
sd x18, 5(x12)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x14, x16
mulw x15, x14, x19
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x18, 6(x11)
li x14, -1 # SDModel boundary_value: integer boundary operand
mulhsu x17, x14, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f15, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
addw x19, x19, x16
feq.d x16, f19, f14
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f16, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
mulw x16, x20, x20
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x20, 7(x10)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x14, x17, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmv.d.x f14, x13
csrrs x17, fflags, x0
fmax.s f17, f20, f14
csrrs x17, fflags, x0
fnmsub.s f19, f15, f17, f17, dyn
csrrs x14, fflags, x0
rem x20, x20, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x17, x19, -1070
c.ebreak
fmadd.s f17, f15, f16, f18, rup
csrrs x13, fflags, x0
fcvt.d.lu f15, x20, rmm
csrrs x16, fflags, x0
li x12, 2415919069
amoand.w.aqrl x15, x17, (x12)
li x12, 2415919040
amoadd.w x18, x16, (x12)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclri x17, x16, 49
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x15, x17, x18
srl x17, x20, x20
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x16, x14
li x10, 2415919065
amomax.w.rl x17, x14, (x10)
li x20, 0 # SDModel boundary_value: integer boundary operand
add.uw x13, x20, x16
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f15, f17, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 8(sp)
fence.i
li x10, 2415919065
amoor.w.aq x13, x16, (x10)
fcvt.d.l f13, x15, rup
csrrs x13, fflags, x0
sltu x19, x14, x14
li x11, 2415919053
amoswap.w.rl x15, x18, (x11)
add x18, x14, x16
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x20, x13, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f20, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919049
fld f20, 9(x8)
csrrs x19, fflags, x0
bclri x18, x15, 27
fltq.d x20, f19, f16
csrrs x19, fflags, x0
c.slli x16, 50
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x18, x13, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f16, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919072
amomaxu.w.aqrl x17, x16, (x12)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x15, x20, x14
addiw x20, x18, -1267
li x11, 2415919059
c.ld x13, 0(x11)
bext x18, x16, x13
c.add x14, x17
fsqrt.s f14, f14, rmm
csrrs x20, fflags, x0
fence.i
fcvtmod.w.d x15, f18, rtz
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f20, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 1(x11)
fcvt.s.w f20, x17, rtz
csrrs x15, fflags, x0
flt.d x17, f20, f14
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x16, x13, 63
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
ctzw x18, x13
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x10)
add x16, x16, x15
fmaxm.s f20, f17, f17
csrrs x19, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sh3add.uw x17, x15, x19
c.li x14, 29
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x17, x19
fcvt.wu.d x16, f13, rdn
csrrs x15, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x18, x20, 17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
and x19, x14, x14
sh2add.uw x16, x13, x15
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
cpopw x14, x20
fsgnjx.s f18, f18, f17
csrrs x18, fflags, x0
li x11, 2415919038
amoand.w.aqrl x13, x19, (x11)
maxu x13, x17, x17
fsgnjn.s f14, f18, f15
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x17, x14, x13
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x16, x16
froundnx.s f15, f14, rdn
csrrs x16, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x20, x16
bclri x19, x18, 36
fence.i
fcvt.d.s f16, f19
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f15, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
lui x16, 888832
fsgnj.d f17, f15, f16
csrrs x13, fflags, x0
fcvt.lu.d x19, f15, rne
csrrs x16, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f16, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.d.lu f17, x20, rup
csrrs x16, fflags, x0
addi x18, x18, 806
andi x20, x18, -1352
froundnx.s f20, f18, rtz
csrrs x20, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f20, 8(x9)
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
binv x18, x14, x20
li x8, 2415919070
fld f17, 7(x8)
csrrs x17, fflags, x0
li x11, 2415919032
flw f13, 2(x11)
csrrs x16, fflags, x0
fleq.d x17, f14, f20
csrrs x17, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.rl x19, x18, (x9)
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f17, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x17, x17, x13
fence.i
c.nop
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x18, 15(x10)
li x2, 2415919057
c.swsp x13, 16(sp)
sext.h x18, x13
c.nop
li x16, 1 # SDModel boundary_value: integer boundary operand
c.add x13, x16
divuw x18, x19, x19
fmv.x.d x14, f15
csrrs x16, fflags, x0
mulh x19, x16, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x19, 0(x9)
c.addw x14, x14
fcvt.w.s x15, f16, rup
csrrs x20, fflags, x0
fsgnjx.d f20, f17, f17
csrrs x20, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
mul x13, x19, x13
li x12, 2415919058
amomaxu.w.aqrl x18, x19, (x12)
c.addi16sp sp, 16
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x19, dyn
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x14, x13
add x15, x13, x14
fnmsub.s f15, f17, f16, f14, rtz
csrrs x20, fflags, x0
csrrwi x17, dscratch0, 12
c.li x14, -31
li x10, 2415919056
lw x20, 13(x10)
fnmsub.d f18, f14, f15, f14, dyn
csrrs x19, fflags, x0
li x8, 2415919047
amomin.d x14, x15, (x8)
binv x15, x17, x16
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x15, x13
binv x20, x16, x14
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x16, rne
csrrs x20, fflags, x0
li x8, 2415919067
amoswap.w.rl x17, x19, (x8)
li x17, -1 # SDModel boundary_value: integer boundary operand
srliw x17, x17, 20
li x13, 1205624405597789932
csrrs x19, dpc, x13
li x2, 2415919059
c.ldsp x19, 16(sp)
remu x16, x18, x13
c.mv x14, x13
fnmsub.s f19, f16, f18, f19, dyn
csrrs x15, fflags, x0
orc.b x18, x14
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x17, x20, (x9)
li x13, -1 # SDModel boundary_value: integer boundary operand
c.or x15, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f19, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.d f14, f15, f13
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f16, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fleq.d x19, f19, f15
csrrs x20, fflags, x0
lui x16, 815104
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x15, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f18, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.addi16sp sp, 16
c.or x13, x14
li x12, 2415919052
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x13, x18, (x12)
fnmadd.d f18, f17, f17, f20, rne
csrrs x14, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
srliw x18, x13, 18
min x13, x16, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f17, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
ori x17, x18, 434
min x16, x18, x17
srlw x15, x14, x15
froundnx.d f18, f19, rmm
csrrs x17, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srli x13, 12
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f19, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
sext.b x14, x19
fsqrt.d f16, f15, dyn
csrrs x14, fflags, x0
fminm.s f16, f17, f13
csrrs x13, fflags, x0
sra x18, x18, x17
subw x20, x18, x18
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 10(x10)
li x13, 1 # SDModel boundary_value: integer boundary operand
ori x15, x13, 504
c.nop
sh1add.uw x13, x15, x18
fmadd.s f17, f17, f18, f18, rdn
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f13, f18, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x20, x14, x14
li x16, 719757347596405665
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrc x13, mtval, x16
fnmadd.s f17, f19, f15, f19, rtz
csrrs x18, fflags, x0
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x18, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f14, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
froundnx.d f18, f20, rdn
csrrs x19, fflags, x0
c.srai x15, 56
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 0(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fle.s x16, f19, f19
csrrs x20, fflags, x0
fmv.x.d x13, f14
csrrs x19, fflags, x0
fmv.w.x f20, x15
csrrs x20, fflags, x0
fsqrt.s f13, f14, dyn
csrrs x14, fflags, x0
c.addi x15, -3
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x14, x17
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x19, x14, 5
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f15, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpop x20, x18
li x8, 2415919036
amoand.d x16, x14, (x8)
fmaxm.d f18, f19, f17
csrrs x15, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x20, x20, (x9)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x17, x14
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x13, x13, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f16, f20, f19, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x16, x19, -468
fle.d x20, f20, f15
csrrs x16, fflags, x0
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 6(x9)
csrrs x15, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.aq x14, x13, (x12)
srliw x14, x19, 19
c.addw x14, x13
li x10, 2415919045
amoadd.d.aq x20, x20, (x10)
li x9, 2415919034
flw f14, 16(x9)
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x14, 8
c.slli x19, 3
fltq.s x20, f14, f14
csrrs x18, fflags, x0
li x8, 2415919065
sd x17, 3(x8)
fcvtmod.w.d x13, f13, rtz
csrrs x13, fflags, x0
fle.s x17, f13, f16
csrrs x18, fflags, x0
froundnx.d f15, f17, dyn
csrrs x16, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 12(x9)
li x11, 2415919035
c.sd x15, 0(x11)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.mv x17, x14
ctz x20, x18
li x15, 0 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x12, 2415919040
lb x19, 5(x12)
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x15, dyn
csrrs x19, fflags, x0
fmaxm.d f13, f14, f15
csrrs x18, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x20, x18, 0
csrrci x13, dcsr, 20
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x14, x20, x16
fclass.s x15, f18
csrrs x20, fflags, x0
li x10, 2415919067
amoor.d.rl x13, x19, (x10)
li x19, 1 # SDModel boundary_value: integer boundary operand
c.addiw x19, -27
fcvt.s.w f15, x20, rup
csrrs x13, fflags, x0
li x9, 2415919050
amoxor.w.rl x13, x14, (x9)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x17, x13, 32
bext x17, x15, x20
li x15, -1 # SDModel boundary_value: integer boundary operand
mulh x20, x15, x19
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x14, x19, 1
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f20, f18, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
sext.b x15, x20
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x14, x14
li x10, 2415919051
fsd f17, 14(x10)
csrrs x17, fflags, x0
fle.s x19, f19, f19
csrrs x14, fflags, x0
fcvt.d.l f15, x15, rdn
csrrs x16, fflags, x0
li x11, 2415919053
amoswap.d.rl x19, x13, (x11)
min x17, x15, x19
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.aq x20, x20, (x8)
li x8, 2415919058
lb x16, 8(x8)
fence.tso
slli.uw x14, x20, 15
min x16, x18, x14
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x14, 41
fsqrt.d f15, f17, rtz
csrrs x20, fflags, x0
li x12, 2415919072
amoand.d.aq x13, x18, (x12)
sext.b x20, x14
fminm.s f19, f19, f15
csrrs x17, fflags, x0
sh3add.uw x18, x17, x19
li x10, 2415919053
c.ld x13, 8(x10)
fli.s f13, 2.5
csrrs x19, fflags, x0
li x19, 5937779035333670553
csrrc x16, dscratch0, x19
li x13, -1 # SDModel boundary_value: integer boundary operand
sra x13, x13, x19
sh2add x15, x15, x15
fsgnjn.s f15, f17, f13
csrrs x15, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
srliw x18, x14, 22
ori x17, x13, 1516
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x16, x19, 47
max x14, x20, x17
fleq.s x13, f17, f17
csrrs x14, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x16, x17, x17
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 16(x10)
li x19, -1 # SDModel boundary_value: integer boundary operand
bseti x15, x19, 9
li x17, -1 # SDModel boundary_value: integer boundary operand
srlw x15, x17, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
srai x20, x14, 33
fence io, i
li x8, 2415919064
amominu.d x14, x19, (x8)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 0(sp)
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 16(x11)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x13, x18, x20
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
fence.i
fcvt.l.d x17, f20, dyn
csrrs x17, fflags, x0
fence io, iorw
fround.s f15, f15, rup
csrrs x16, fflags, x0
slli x15, x14, 59
fence or, ow
fnmsub.d f18, f14, f20, f18, rmm
csrrs x17, fflags, x0
c.ebreak
mulhu x13, x20, x14
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x19, 12(sp)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x14, x15, (x12)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x18, x20, x16
fmin.s f16, f13, f16
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f18, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.tso
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
add x19, x15, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x17, x14, -305
srl x18, x20, x18
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x20, x17
fcvt.d.wu f13, x15
csrrs x14, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
bclr x16, x15, x16
add x15, x16, x16
li x12, 2415919055
c.sd x14, 0(x12)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 0(sp)
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x16, 1(x9)
fmul.d f18, f19, f19, rdn
csrrs x14, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x17, 21
fcvt.d.l f19, x18, dyn
csrrs x18, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x18, x13, x20
fnmadd.s f17, f13, f18, f20, rne
csrrs x17, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x20, x14
fcvt.l.s x13, f19, rup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f17, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.tso
c.sub x13, x14
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x17, 26
andi x17, x13, -811
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x16, x20
fmsub.s f20, f16, f20, f19, rtz
csrrs x15, fflags, x0
fence.tso
li x12, 2415919034
lb x20, 1(x12)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x19, x18, x18
bseti x19, x16, 4
li x16, 0 # SDModel boundary_value: integer boundary operand
xor x17, x16, x18
orc.b x18, x17
fmin.s f15, f18, f18
csrrs x18, fflags, x0
sub x19, x16, x16
fsgnjn.s f19, f19, f15
csrrs x16, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.aq x17, x17, (x10)
remu x18, x18, x16
li x11, 2415919041
amominu.d.aq x20, x20, (x11)
fmin.s f17, f18, f19
csrrs x16, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
max x16, x14, x20
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x17, x18, x13
li x12, 2415919040
fsd f16, 8(x12)
csrrs x14, fflags, x0
c.lui x14, 0xfffee
fsub.d f15, f17, f13, rup
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x14, x17
fsgnjn.d f16, f13, f14
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x13, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f20, f14, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
sllw x20, x13, x17
c.addw x14, x13
srlw x17, x13, x18
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x13, x19
clz x20, x15
li x12, 2415919045
amoxor.d.aq x16, x14, (x12)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
add x20, x15, x20
fdiv.s f17, f16, f17, rtz
csrrs x16, fflags, x0
li x2, 2415919067
c.ldsp x15, 8(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f20, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919058
fsw f16, 13(x10)
csrrs x19, fflags, x0
li x2, 2415919051
c.swsp x17, 12(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f15, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
srliw x15, x14, 0
fclass.s x17, f19
csrrs x13, fflags, x0
li x11, 2415919062
amoxor.w.rl x17, x14, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f19, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919037
amoand.d.aqrl x16, x19, (x12)
fsgnjx.d f19, f19, f14
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f13, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.rl x17, x20, (x9)
li x14, 792873746005138237
csrrc x20, mscratch, x14
srlw x19, x18, x17
feq.s x17, f18, f16
csrrs x16, fflags, x0
fcvt.w.s x17, f20, dyn
csrrs x17, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
clz x18, x20
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x14, 4(x12)
slt x18, x17, x14
li x10, 2415919032
amoadd.d.aqrl x13, x15, (x10)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x20, x17
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x13, x15, (x10)
c.xor x13, x14
fence iw, ow
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
min x16, x15, x13
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x16, 13(x10)
sh3add.uw x16, x20, x14
remw x19, x17, x19
li x13, -1 # SDModel boundary_value: integer boundary operand
slli x20, x13, 40
sra x16, x13, x20
fdiv.d f16, f14, f17, rtz
csrrs x14, fflags, x0
li x12, 2415919072
amoand.w x14, x13, (x12)
fnmsub.s f16, f19, f17, f15, rdn
csrrs x17, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x13, x17, (x9)
sh3add x17, x16, x18
srai x19, x20, 34
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f17, 13(x12)
csrrs x19, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x20, rne
csrrs x17, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
slti x13, x20, -35
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -1571954459742680011 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 7971794342285606995 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f16, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x20, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f14, f18, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fnmadd.s f14, f16, f16, f15, dyn
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f16, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x16, x19, x17
mulhu x20, x14, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -7210001228374518171
li x19, 0 # SDModel boundary_value: integer boundary operand
csrrc x17, time, x19
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x20, x17, 29
remuw x18, x14, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
andi x17, x18, -497
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x20, 3(x12)
li x17, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x17
csrrs x13, fflags, x0
fence.tso
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f15, f14, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919043
li x13, 0 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x13, x15, (x12)
li x14, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x14, x15
li x8, 2415919045
amomaxu.w.aq x14, x14, (x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f17, f20, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 15(x10)
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f19, 8(x11)
csrrs x19, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x20, x20, x18
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x15, x15, x14
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x20, x20, 18
fltq.d x18, f18, f15
csrrs x14, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x16, x20, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x19, x19, x19
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x15, x14, 55
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x17, x15, (x10)
fnmsub.d f15, f15, f17, f15, rtz
csrrs x15, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x14, rne
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f14, f20, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fnmsub.d f14, f20, f13, f15, rne
csrrs x14, fflags, x0
sll x19, x14, x18
flt.d x17, f20, f15
csrrs x18, fflags, x0
fnmsub.d f20, f19, f16, f16, rup
csrrs x19, fflags, x0
c.or x14, x14
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f17, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919066
fld f20, 3(x11)
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f15, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x18, dyn
csrrs x14, fflags, x0
addw x20, x18, x15
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x16, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
mulw x16, x13, x18
c.andi x15, -3
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4395758003514190164 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f17, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x16, x15
c.li x20, -30
fdiv.s f20, f16, f14, rmm
csrrs x15, fflags, x0
c.srli x13, 55
fcvt.d.s f19, f19
csrrs x17, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 12(sp)
fmin.s f16, f16, f19
csrrs x14, fflags, x0
fminm.s f20, f20, f15
csrrs x18, fflags, x0
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x13, x19
fcvt.d.l f19, x18, rtz
csrrs x16, fflags, x0
divu x14, x18, x16
fmadd.d f15, f17, f18, f18, rne
csrrs x18, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
max x15, x14, x14
cpopw x14, x14
fmin.s f19, f14, f18
csrrs x20, fflags, x0
xori x17, x13, -1016
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x15, 8(sp)
remw x19, x16, x18
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 10(x9)
minu x14, x17, x15
zext.h x20, x15
li x16, 0 # SDModel boundary_value: integer boundary operand
slli.uw x15, x16, 40
max x17, x20, x19
li x8, 2415919053
amoadd.w.aq x20, x16, (x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2499766224 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1774439072 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f19, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x11, 2415919058
amoor.w x14, x19, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.d x13, f14, f19
csrrs x17, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
c.mv x17, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addi x13, -12
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x14, x15
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x20, x13, (x8)
sh2add x20, x14, x13
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x18, x20, x16
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x18, -28
fadd.s f13, f17, f19, rdn
csrrs x19, fflags, x0
sraw x18, x15, x19
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
slt x16, x17, x18
slliw x19, x15, 15
li x15, 1 # SDModel boundary_value: integer boundary operand
bseti x15, x15, 15
li x8, 2415919053
flw f16, 0(x8)
csrrs x19, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x15, x13, (x8)
fminm.s f15, f13, f14
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 16(x12)
fcvt.w.d x16, f20, dyn
csrrs x14, fflags, x0
fmsub.s f16, f17, f16, f16, rmm
csrrs x15, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
addw x15, x18, x20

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