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
li x13, 0xf48d342286ed0868
li x14, 0x1fb1be2d2fa69f7c
li x15, 0xbcef9629969724a5
li x16, 0x829709794a9f8793
li x17, 0xb3e7abe5c4812cf8
li x18, 0xd7b2eda65430b6f8
li x19, 0x460fe10093cc11af
li x20, 0x2e6678d33b3b576b
li x8, 0xb1d7164e17150a8b
fmv.d.x f13, x8
li x8, 0x385fb00298f7401
fmv.d.x f14, x8
li x8, 0x4013ce7e52aa228d
fmv.d.x f15, x8
li x8, 0x156e06296e4e51a2
fmv.d.x f16, x8
li x8, 0x93203471acb440d2
fmv.d.x f17, x8
li x8, 0x606662101e798f2e
fmv.d.x f18, x8
li x8, 0xd8010436e50f01ea
fmv.d.x f19, x8
li x8, 0x4930b222f346e940
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6ecef137469b8626
sd x10, 0(x9)
li x10, 0xeeee43d62b5ef1fa
sd x10, 8(x9)
li x10, 0xb815b3009657a5
sd x10, 16(x9)
li x10, 0xc9e57a108b0988d0
sd x10, 24(x9)
li x10, 0x33a9603f6e29b69f
sd x10, 32(x9)
li x10, 0xb9e133920ea561a6
sd x10, 40(x9)
li x10, 0x33ab452737d27ee9
sd x10, 48(x9)
li x10, 0x5c28202228e749b6
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence or, orw
bexti x14, x16, 41
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f19, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.s f19, f19, f14
csrrs x13, fflags, x0
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x17, x13, x13
fence.i
li x2, 2415919068
c.swsp x16, 8(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f16, f17, f18, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
and x18, x18, x13
li x12, 2415919051
sw x14, 1(x12)
li x2, 2415919065
c.lwsp x16, 8(sp)
li x12, 2415919060
amomin.d.rl x17, x20, (x12)
li x9, 2415919045
lh x17, 2(x9)
fmul.s f19, f16, f19, dyn
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f16, f15, f14, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
ctz x16, x16
c.add x17, x20
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x18, x14
fltq.d x17, f15, f14
csrrs x15, fflags, x0
c.lui x15, 0x9
c.li x16, -24
andi x17, x14, 1711
add.uw x14, x14, x19
remw x18, x14, x16
fsqrt.d f15, f17, dyn
csrrs x15, fflags, x0
li x12, 2415919070
amoswap.w.aqrl x13, x20, (x12)
fround.s f16, f15, dyn
csrrs x19, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x14, x15
c.srli x13, 48
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f17, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
froundnx.s f16, f15, rne
csrrs x17, fflags, x0
min x17, x17, x17
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x19, x16
li x17, -1 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x17, x14
li x14, -1 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 0(x10)
li x10, 2415919064
amoand.w x15, x14, (x10)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
srli x14, x13, 20
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x17, x14, x19
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x18, x14
fence.tso
ori x15, x19, 1052
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x17, rdn
csrrs x20, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x18
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -3363738078709618179 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f13, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
sll x15, x20, x18
li x2, 2415919034
c.ldsp x13, 8(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x17, x14, x16
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x13, dyn
csrrs x20, fflags, x0
csrrci x16, dcsr, 2
mulhsu x20, x20, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f17, f18, f16, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 11(x12)
subw x14, x20, x19
li x10, 2415919050
lbu x14, 2(x10)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
and x17, x20, x14
fmaxm.d f15, f20, f15
csrrs x16, fflags, x0
froundnx.s f15, f16, rmm
csrrs x13, fflags, x0
fcvt.d.w f20, x19
csrrs x18, fflags, x0
fli.s f14, 256.0
csrrs x13, fflags, x0
fcvt.d.wu f19, x19
csrrs x16, fflags, x0
fadd.d f17, f19, f19, rup
csrrs x17, fflags, x0
fminm.d f17, f18, f19
csrrs x14, fflags, x0
li x8, 2415919056
li x16, 0 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x16, x18, (x8)
li x11, 2415919048
sd x13, 14(x11)
fence.i
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x13, x18, (x11)
li x14, 0 # SDModel boundary_value: integer boundary operand
c.and x14, x14
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x17, rdn
csrrs x17, fflags, x0
li x11, 2415919046
lb x16, 13(x11)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x13, 40
cpop x14, x18
li x20, 0 # SDModel boundary_value: integer boundary operand
and x19, x20, x15
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x16, dyn
csrrs x17, fflags, x0
c.subw x13, x15
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x17, x14, x19
li x12, 2415919045
li x14, 1 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x14, x13, (x12)
li x19, -1 # SDModel boundary_value: integer boundary operand
bclr x13, x19, x13
froundnx.s f13, f15, rtz
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f15, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x13, -16
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 9(x10)
csrrs x20, fflags, x0
slli x15, x14, 63
ctzw x19, x20
sraiw x20, x20, 24
sext.h x17, x15
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclri x13, x18, 43
li x9, 2415919064
amoadd.w x15, x18, (x9)
li x10, 2415919035
lhu x14, 16(x10)
fence.tso
clz x17, x19
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f14, f19, f18, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
andi x18, x20, -441
li x18, -1 # SDModel boundary_value: integer boundary operand
sllw x16, x18, x20
fmv.w.x f14, x20
csrrs x16, fflags, x0
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x14, x13, x20
fence.i
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x20, x17, 22
fmv.d.x f15, x16
csrrs x20, fflags, x0
li x12, 2415919052
flw f17, 2(x12)
csrrs x13, fflags, x0
addiw x16, x15, -559
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x13, x16, (x11)
fence.i
fmax.d f20, f17, f15
csrrs x13, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x18, x18
fence.i
li x10, 2415919034
c.lw x13, 16(x10)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x14, x15, 62
fence.tso
fnmadd.d f19, f14, f18, f20, rne
csrrs x13, fflags, x0
fsgnj.d f17, f18, f18
csrrs x20, fflags, x0
binv x20, x15, x14
fnmsub.d f16, f16, f18, f19, rup
csrrs x15, fflags, x0
flt.d x15, f19, f16
csrrs x17, fflags, x0
andi x16, x19, 1939
fcvt.s.d f14, f20, rup
csrrs x15, fflags, x0
fence.tso
fsqrt.s f17, f18, dyn
csrrs x14, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x17, x16, (x12)
c.ebreak
fence.tso
fleq.s x16, f20, f19
csrrs x19, fflags, x0
fsgnjx.s f20, f19, f14
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
minu x14, x16, x13
li x11, 2415919051
amoswap.d x20, x20, (x11)
li x8, 2415919066
li x19, -1 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x19, x13, (x8)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x15, 54
fence.i
fcvt.d.l f16, x18, rdn
csrrs x13, fflags, x0
li x8, 2415919058
sw x17, 2(x8)
fdiv.s f16, f13, f18, dyn
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f19, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x14, x15, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f14, f19, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 11(x10)
mulw x16, x17, x18
zext.h x13, x17
fsgnjx.d f15, f20, f19
csrrs x14, fflags, x0
li x11, 2415919058
c.sw x13, 0(x11)
li x19, 1 # SDModel boundary_value: integer boundary operand
clz x19, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 418810421636389597 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -3469747824522974091 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f20, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x13, x19, (x11)
li x12, 2415919032
sb x17, 0(x12)
c.mv x15, x17
fadd.d f16, f17, f14, dyn
csrrs x13, fflags, x0
sllw x19, x16, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.s.l f20, x18, dyn
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f17, f13, f20, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
c.add x16, x17
li x2, 2415919063
c.ldsp x18, 8(sp)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
binv x19, x15, x14
fcvt.s.l f18, x14, dyn
csrrs x18, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
andi x20, x16, -1548
flt.s x19, f15, f14
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f17, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
bseti x19, x14, 47
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x18, x15, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2803911476935113613 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -1486737690138253086 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f18, f14, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f19, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 4(sp)
fcvt.w.d x13, f20, dyn
csrrs x19, fflags, x0
minu x16, x15, x15
li x17, -1 # SDModel boundary_value: integer boundary operand
cpopw x16, x17
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x14, x17, x17
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 16(sp)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f15, f19, f13, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.or x14, x13
li x8, 2415919049
amoor.d.aqrl x14, x13, (x8)
fence.i
srai x19, x16, 25
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x19, x17, (x10)
li x10, 2415919058
ld x13, 15(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f16, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x13, x16
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x13, x19
c.addw x14, x13
fmsub.s f18, f17, f18, f18, rtz
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
xori x14, x18, 902
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x17, rtz
csrrs x16, fflags, x0
sh3add.uw x16, x19, x14
addi x16, x14, -1466
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x18, x19
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
fence.tso
c.srai x13, 4
li x10, 2415919032
fld f18, 13(x10)
csrrs x18, fflags, x0
fnmsub.s f18, f15, f13, f19, rne
csrrs x17, fflags, x0
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 14(x9)
li x11, 2415919053
amominu.w.aq x16, x17, (x11)
li x12, 2415919038
sw x15, 6(x12)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x20, x18
fltq.s x17, f20, f14
csrrs x19, fflags, x0
xori x16, x19, -569
bset x20, x16, x15
li x8, 2415919061
amoxor.w x14, x20, (x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f16, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnjn.s f18, f15, f18
csrrs x19, fflags, x0
fli.s f19, 0.625
csrrs x20, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
bext x15, x14, x20
divw x13, x19, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f20, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f20, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
bexti x17, x16, 60
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x18, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f13, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f13, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x13
csrrs x19, fflags, x0
c.ebreak
li x15, 1 # SDModel boundary_value: integer boundary operand
c.or x14, x15
sra x18, x14, x20
fmsub.d f19, f20, f20, f18, dyn
csrrs x13, fflags, x0
li x10, 2415919036
fld f19, 1(x10)
csrrs x18, fflags, x0
fmul.s f16, f16, f20, dyn
csrrs x15, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
srliw x16, x18, 5
fdiv.s f16, f18, f15, rtz
csrrs x18, fflags, x0
andi x17, x19, -629
sltiu x18, x18, 685
fence.i
fclass.d x14, f15
csrrs x14, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w x17, x20, (x8)
fltq.s x19, f20, f13
csrrs x19, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sll x20, x18, x19
li x10, 2415919046
amomin.w.aqrl x20, x14, (x10)
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f13, 4(x8)
csrrs x18, fflags, x0
c.add x16, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x16, 20
mulhu x14, x13, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f18, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.tso
remw x13, x19, x17
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x14, x20, 51
fclass.d x20, f18
csrrs x18, fflags, x0
fcvt.s.d f14, f14, rdn
csrrs x18, fflags, x0
fltq.s x16, f14, f19
csrrs x20, fflags, x0
c.or x14, x13
fminm.s f14, f18, f15
csrrs x13, fflags, x0
fsgnj.s f14, f20, f16
csrrs x17, fflags, x0
fmax.s f17, f15, f14
csrrs x15, fflags, x0
div x17, x17, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
c.and x14, x13
rem x20, x18, x15
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x19, x17, (x9)
fltq.d x14, f18, f13
csrrs x17, fflags, x0
max x18, x15, x17
li x9, 2415919059
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x17, x15, (x9)
fence.i
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x17, x18
slliw x13, x15, 4
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x16, x13, x19
c.or x13, x15
li x11, 2415919067
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x15, x14, (x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f16, f13, f19, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.subw x15, x15
clz x17, x15
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f16, f18, f17, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919056
flw f13, 7(x8)
csrrs x16, fflags, x0
fmadd.s f16, f18, f18, f15, rne
csrrs x13, fflags, x0
c.slli x20, 57
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x20, x20
fsgnjx.d f15, f14, f16
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919066
amoxor.d.aqrl x16, x17, (x10)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x19, x13, x18
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binv x13, x14, x18
li x10, 2415919041
amoxor.w.rl x18, x19, (x10)
maxu x13, x18, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
bexti x15, x13, 33
li x14, -1 # SDModel boundary_value: integer boundary operand
mul x20, x14, x14
fle.s x18, f20, f17
csrrs x20, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x17, dyn
csrrs x14, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f14, f20, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x20, rtz
csrrs x13, fflags, x0
li x12, 2415919035
amoadd.d.aq x15, x15, (x12)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x15, -21
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x15, x17
li x11, 2415919044
lw x13, 5(x11)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x18, x16, -269
li x19, 0 # SDModel boundary_value: integer boundary operand
sll x19, x19, x13
c.ebreak
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x17, x16, 24
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x19, x19, (x8)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
minu x16, x15, x13
li x9, 2415919062
c.lw x13, 16(x9)
cpop x15, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f18, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.wu.s x20, f17, dyn
csrrs x16, fflags, x0
fltq.d x19, f15, f17
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x13, x13, (x9)
li x11, 2415919065
amominu.w x19, x17, (x11)
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 12(x11)
li x20, -9223372036854775805
csrrw x13, mcause, x20
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x15, x20, x20
li x12, 2415919043
lbu x17, 10(x12)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x15, x18
rem x19, x20, x20
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.rl x20, x18, (x9)
c.addiw x14, -20
li x16, 1 # SDModel boundary_value: integer boundary operand
maxu x20, x16, x16
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x20, x20, (x10)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x14, x16, 1536
and x14, x15, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f13, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
cpop x13, x17
fmaxm.d f20, f17, f18
csrrs x18, fflags, x0
fleq.s x15, f20, f17
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f20, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
minu x16, x19, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x16, x19, 23
fcvt.d.w f13, x17
csrrs x17, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
bclr x16, x16, x19
li x8, 2415919068
fld f13, 6(x8)
csrrs x14, fflags, x0
binvi x14, x15, 20
fltq.s x15, f14, f19
csrrs x14, fflags, x0
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fcvt.d.s f18, f18
csrrs x18, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f19, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvtmod.w.d x13, f14, rtz
csrrs x14, fflags, x0
li x9, 2415919048
amomin.w.aq x19, x13, (x9)
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x19, x16
c.srai x13, 10
c.add x18, x19
fltq.s x13, f17, f15
csrrs x19, fflags, x0
li x2, 2415919045
c.ldsp x15, 8(sp)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x18, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
sh2add.uw x13, x13, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
bext x15, x15, x14
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x15, x18, x13
sraw x16, x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f17, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fdiv.d f20, f13, f16, rmm
csrrs x16, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
subw x18, x17, x17
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 4(x12)
fsqrt.d f13, f18, dyn
csrrs x20, fflags, x0
fltq.s x20, f13, f20
csrrs x20, fflags, x0
sub x13, x19, x17
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x15, x14, 13
fltq.s x18, f16, f17
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x17, x18
xor x16, x20, x18
fle.s x16, f17, f17
csrrs x14, fflags, x0
binvi x14, x16, 17
li x20, 1 # SDModel boundary_value: integer boundary operand
sext.b x16, x20
fcvt.d.wu f19, x20
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f20, f13, f15, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.d f19, f17, f13
csrrs x17, fflags, x0
fcvt.w.s x19, f15, dyn
csrrs x13, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x15, dyn
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x14, x17
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
xor x19, x16, x19
c.mv x13, x20
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x15, x17, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f17, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
add.uw x19, x15, x17
max x19, x20, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f14, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f17, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x9)
li x9, 2415919070
sh x13, 12(x9)
fsgnjx.d f16, f18, f19
csrrs x18, fflags, x0
fence.tso
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
zext.h x15, x13
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x16, x16
sraiw x19, x15, 30
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.d.wu f20, x19
csrrs x17, fflags, x0
fsgnjn.s f19, f13, f18
csrrs x19, fflags, x0
fnmadd.s f17, f16, f18, f16, dyn
csrrs x13, fflags, x0
fmin.d f19, f13, f15
csrrs x20, fflags, x0
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x13, x14
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 14(x9)
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x10)
slliw x13, x20, 6
c.slli x13, 33
maxu x20, x17, x15
fltq.s x16, f17, f19
csrrs x18, fflags, x0
fence.i
srlw x19, x14, x13
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x15, x13, (x11)
lui x16, 290816
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x18, x18, (x10)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x14, x16
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 15(x12)
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 8(x8)
fcvt.d.l f16, x19, dyn
csrrs x13, fflags, x0
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x19, 7(x10)
li x10, 2415919052
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x17, x16, (x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
sll x16, x18, x14
li x15, 1 # SDModel boundary_value: integer boundary operand
cpop x14, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f20, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
flt.d x15, f16, f19
csrrs x14, fflags, x0
fmadd.d f15, f17, f19, f15, rmm
csrrs x20, fflags, x0
fsqrt.s f20, f17, rne
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f13, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x15, x17, x16
fmul.s f17, f16, f14, dyn
csrrs x20, fflags, x0
li x2, 2415919060
c.ldsp x13, 0(sp)
fclass.d x13, f16
csrrs x18, fflags, x0
fence.i
li x11, 2415919042
ld x19, 1(x11)
fsqrt.s f15, f18, dyn
csrrs x14, fflags, x0
bseti x20, x16, 38
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x14, rdn
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1407440669 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1039718685 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f14, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919050
lw x14, 11(x10)
fence.tso
srliw x16, x20, 6
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 4(x11)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x14, x16, 1321
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f16, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnj.d f13, f16, f18
csrrs x14, fflags, x0
fmv.d.x f13, x19
csrrs x15, fflags, x0
fleq.d x16, f15, f13
csrrs x20, fflags, x0
li x10, 2415919049
amominu.w.aq x13, x17, (x10)
fence.i
fcvt.s.w f20, x20, rne
csrrs x18, fflags, x0
fltq.d x15, f13, f18
csrrs x18, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
bclr x18, x18, x18
sh1add.uw x16, x18, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f19, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x19, x18, (x9)
li x9, 2415919035
sb x17, 0(x9)
fminm.d f16, f15, f18
csrrs x14, fflags, x0
fdiv.s f20, f17, f19, rmm
csrrs x15, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sext.h x15, x15
sraw x19, x15, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f14, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919066
amomax.d.aqrl x14, x17, (x9)
li x9, 2415919055
amomax.w x14, x15, (x9)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
mul x17, x19, x17
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 0(x11)
fltq.s x14, f20, f19
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f13, f14, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
c.li x18, -32
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x17, x16
li x13, 0 # SDModel boundary_value: integer boundary operand
bclr x20, x13, x18
fsgnjn.s f14, f14, f14
csrrs x13, fflags, x0
fcvt.d.lu f18, x17, rtz
csrrs x19, fflags, x0
minu x15, x20, x19
fcvt.l.s x15, f20, dyn
csrrs x20, fflags, x0
flt.d x17, f14, f15
csrrs x17, fflags, x0
li x10, 2415919044
sh x17, 4(x10)
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 8(x11)
fminm.d f17, f14, f16
csrrs x17, fflags, x0
fsgnj.d f15, f14, f14
csrrs x14, fflags, x0
sltiu x18, x17, -1880
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x18, x13, (x10)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x18, rne
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x8)
srliw x16, x19, 25
mulw x16, x18, x18
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
bclr x20, x15, x14
li x17, -1 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x17, x16
fsgnjn.d f16, f17, f18
csrrs x19, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x16, rne
csrrs x14, fflags, x0
fmin.d f20, f18, f16
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
bclr x13, x16, x16
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x13, x14, (x8)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x13, x14
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f13, f16, f18, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
sra x18, x15, x17
fcvt.s.w f20, x16, rup
csrrs x20, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x18, x15, (x11)
c.xor x14, x14
c.andi x13, -16
c.andi x14, -26
fcvtmod.w.d x17, f18, rtz
csrrs x16, fflags, x0
fadd.d f14, f15, f14, dyn
csrrs x13, fflags, x0
li x8, 2415919047
amomaxu.d.rl x20, x20, (x8)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.aq x18, x19, (x10)
li x18, 1 # SDModel boundary_value: integer boundary operand
subw x18, x18, x19
fle.d x20, f18, f17
csrrs x19, fflags, x0
sext.b x14, x17
li x18, -1 # SDModel boundary_value: integer boundary operand
and x18, x18, x14
sh2add x17, x18, x15
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x18, x15, (x10)
binvi x17, x19, 10
li x10, 2415919067
lhu x13, 9(x10)
li x12, 2415919072
amoor.w.aqrl x15, x19, (x12)
fnmsub.d f17, f14, f18, f16, rdn
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f15, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
mulh x14, x15, x14
slli x20, x17, 2
li x16, -1 # SDModel boundary_value: integer boundary operand
zext.h x14, x16
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x14
csrrs x17, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
mul x18, x18, x13
andi x14, x13, 365
li x12, 2415919063
amoand.w.rl x15, x14, (x12)
li x19, 4390848575395840727
li x19, 0 # SDModel boundary_value: integer boundary operand
csrrw x13, mtval2, x19
li x13, 1 # SDModel boundary_value: integer boundary operand
srlw x13, x13, x13
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x17, rup
csrrs x18, fflags, x0
li x9, 2415919049
amomin.d x16, x15, (x9)
fcvt.d.wu f19, x14
csrrs x19, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x13, x13
remw x16, x19, x18
addi x15, x13, -850
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x18, x19, -1263
fcvtmod.w.d x18, f14, rtz
csrrs x18, fflags, x0
remw x14, x15, x19
c.slli x13, 40
cpopw x19, x18
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x13, x16, 20
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x13, 43
li x8, 2415919047
amoor.d.aq x14, x16, (x8)
li x19, -1 # SDModel boundary_value: integer boundary operand
addw x13, x19, x18
fmsub.d f16, f20, f20, f17, dyn
csrrs x18, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x17, x16, x18
sh2add x20, x14, x16
li x14, 1 # SDModel boundary_value: integer boundary operand
slt x18, x14, x15
fltq.d x13, f14, f16
csrrs x14, fflags, x0
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x17, 7(x12)
srlw x20, x13, x17
srai x15, x18, 30
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x17, x16
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x13, rmm
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
mul x17, x20, x15
mulw x15, x15, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f20, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
srli x19, x16, 16
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x14, x19, x19
fli.s f13, 0.375
csrrs x20, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x20, x19, x17
bexti x16, x13, 46
feq.s x16, f17, f18
csrrs x13, fflags, x0
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x16, 4(x8)
mul x14, x17, x14
minu x20, x15, x16
li x18, -1 # SDModel boundary_value: integer boundary operand
sh3add x16, x18, x13
fcvt.s.d f20, f17, dyn
csrrs x14, fflags, x0
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 11(x8)
csrrs x20, fflags, x0
sh3add.uw x17, x19, x20
li x12, 2415919072
flw f13, 15(x12)
csrrs x15, fflags, x0
sltu x13, x13, x20
fltq.d x19, f15, f13
csrrs x14, fflags, x0
sh3add.uw x13, x18, x18
subw x13, x16, x20
li x16, 2272070443824568355
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x13, instret, x16
fcvt.d.l f19, x20, dyn
csrrs x16, fflags, x0
fminm.d f17, f15, f18
csrrs x13, fflags, x0
div x14, x16, x14
sltu x20, x20, x20
remu x17, x18, x19
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 8(sp)
li x2, 2415919055
c.sdsp x17, 8(sp)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x15, 0(x12)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x13, dyn
csrrs x16, fflags, x0
li x15, 3
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrs x14, frm, x15
li x2, 2415919036
c.lwsp x20, 0(sp)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x19, x17
fence.i
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x20, x20, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f15, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fleq.s x15, f16, f18
csrrs x19, fflags, x0
sraw x19, x16, x15
fence.i
and x17, x19, x16
xor x17, x16, x13
fmax.d f15, f17, f14
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x18, x15
fcvt.s.l f15, x14, rtz
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f16, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmv.d.x f16, x17
csrrs x13, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x19, rtz
csrrs x13, fflags, x0
fsgnjn.s f20, f17, f14
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f16, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f19, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 758143560 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f13, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x19, x19, (x12)
or x17, x20, x15
fmv.w.x f16, x15
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x15, rtz
csrrs x14, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x18, x15, 795
sh2add x18, x19, x18
fcvt.s.lu f14, x17, rtz
csrrs x20, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x9)
fminm.d f19, f20, f20
csrrs x16, fflags, x0
add x16, x19, x16
mulhu x14, x17, x17
li x10, 2415919032
c.sw x14, 8(x10)
mulhu x14, x16, x19
fcvt.l.s x20, f19, rne
csrrs x18, fflags, x0
fsgnjn.d f19, f15, f20
csrrs x18, fflags, x0
feq.d x16, f19, f19
csrrs x18, fflags, x0
mul x13, x18, x18
c.slli x20, 34
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x13, rdn
csrrs x14, fflags, x0
c.add x20, x20
fnmadd.d f18, f19, f18, f19, rup
csrrs x13, fflags, x0
li x10, 2415919063
amomin.w.rl x17, x18, (x10)
addi x16, x16, 631
c.and x13, x14
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x17, x13, x13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x13, x18
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x15, dyn
csrrs x16, fflags, x0
fmv.d.x f17, x19
csrrs x14, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x20, dyn
csrrs x18, fflags, x0
fcvt.lu.s x20, f18, dyn
csrrs x14, fflags, x0
li x12, 2415919034
lb x14, 9(x12)
sh1add x15, x13, x13
fmsub.d f17, f18, f19, f17, rdn
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f17, f20, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919052
c.sdsp x18, 8(sp)
fcvt.s.l f15, x17, dyn
csrrs x14, fflags, x0
fsgnjx.s f15, f15, f14
csrrs x17, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x20, x13, 42
c.nop
li x12, 2415919063
amoswap.d.rl x15, x18, (x12)
li x18, 0 # SDModel boundary_value: integer boundary operand
sraiw x17, x18, 31
fence.i
li x10, 2415919052
amomax.d.rl x19, x14, (x10)
li x8, 2415919049
amomax.d.rl x13, x17, (x8)
ori x15, x15, 1927
xori x19, x15, -646
li x14, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x14
csrrs x14, fflags, x0
andi x15, x20, 1532
li x12, 2415919060
fsw f17, 14(x12)
csrrs x19, fflags, x0
fleq.s x13, f18, f13
csrrs x19, fflags, x0
cpopw x15, x20
c.add x16, x13
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 16(x10)
csrrs x17, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
slli x19, x19, 50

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