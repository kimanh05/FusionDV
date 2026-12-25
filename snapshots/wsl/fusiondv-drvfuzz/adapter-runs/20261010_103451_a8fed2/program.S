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
li x13, 0x78e3cc3fc0a75ae5
li x14, 0xb90d89a35418098f
li x15, 0x50450b0c8223b9f
li x16, 0x5759d9dbc64cacfb
li x17, 0x8c8760ebb33bc1d
li x18, 0x2810de4a284a072c
li x19, 0xe2b68668ecff0926
li x20, 0x2aadea5dbcba621a
li x8, 0x92d50a50bc8f022b
fmv.d.x f13, x8
li x8, 0xd1ba1405af56d39e
fmv.d.x f14, x8
li x8, 0x79703d03babfab83
fmv.d.x f15, x8
li x8, 0xdf1072ae5e9c452c
fmv.d.x f16, x8
li x8, 0x81e4f76987e6c71e
fmv.d.x f17, x8
li x8, 0x8d6befb7a4d75758
fmv.d.x f18, x8
li x8, 0x32b3f07b5acfef2b
fmv.d.x f19, x8
li x8, 0xbc34a2bd3fd031b2
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x542cf45493ab9e9f
sd x10, 0(x9)
li x10, 0x8f1d98eba836244e
sd x10, 8(x9)
li x10, 0xac42f65c9e024f12
sd x10, 16(x9)
li x10, 0x7a32d366e779b01e
sd x10, 24(x9)
li x10, 0xcfd1d79383c8fd76
sd x10, 32(x9)
li x10, 0x96a9374625b6b63c
sd x10, 40(x9)
li x10, 0x2c8de5f881f9e7b8
sd x10, 48(x9)
li x10, 0x1ea99836d28dbeeb
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x13, 13
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x20, x17, x20
li x16, 1 # SDModel boundary_value: integer boundary operand
slti x13, x16, -1520
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f20, f15, f14, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919035
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x20, x13, (x10)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x19, x17
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x15, x15, x16
li x15, 1 # SDModel boundary_value: integer boundary operand
sh2add x19, x15, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f20, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f14, f19, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 1(x11)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x20, x13, (x11)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x16, x18, x20
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 11(x9)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x14, x20, -63
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x14, rmm
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f14, f18, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
cpop x13, x15
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x16, x16, x18
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f16, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmul.s f14, f16, f16, rne
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f18, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
subw x14, x14, x13
li x18, 0 # SDModel boundary_value: integer boundary operand
bext x13, x18, x17
li x17, 1 # SDModel boundary_value: integer boundary operand
cpopw x18, x17
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f20, f17, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f19, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
binv x16, x16, x14
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x18, x18
fle.d x15, f20, f20
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x14, x14, x14
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x15, x17, (x12)
li x18, 1 # SDModel boundary_value: integer boundary operand
addw x17, x18, x19
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x13, rmm
csrrs x19, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
bclr x19, x17, x18
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 8(sp)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f17, x15, rtz
csrrs x16, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
slt x16, x16, x13
li x17, -1 # SDModel boundary_value: integer boundary operand
subw x20, x17, x17
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x16, x20
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x16, x16, x14
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x15, x16, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f17, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f20, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f14, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add.uw x16, x20, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x15, 0(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f13, f14, f17, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
and x18, x20, x14
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x16, x14
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x16, x14, -70
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 3(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x16, x16, x16
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x15, x20, (x8)
fence.i
li x16, 0 # SDModel boundary_value: integer boundary operand
c.add x14, x16
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x18, 1 # SDModel boundary_value: integer boundary operand
bset x18, x18, x20
li x17, -1 # SDModel boundary_value: integer boundary operand
xori x15, x17, -1335
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x20, x18, (x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 6422322229899832164 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4847929069729399251 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f13, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x14, x19, x15
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x14, x16, x18
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x19, 1(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f18, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x17
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x16, x20
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
and x19, x20, x15
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x17, x18, x19
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x15, -29
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f19, 0(x10)
csrrs x15, fflags, x0
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sext.b x14, x19
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x19, x17, x17
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x14, x19, 1686
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f17, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f15, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919033
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x19, x17, (x10)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add x14, x20, x13
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.rl x16, x18, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x15, x19
fleq.s x18, f15, f16
csrrs x15, fflags, x0
li x12, 2415919070
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x16, x13, (x12)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x18, x15, (x12)
li x8, 2415919041
li x15, 0 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x15, x19, (x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f15, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x15, x14, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f14, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fli.s f18, 128.0
csrrs x20, fflags, x0
fence.tso
fli.s f17, 4.0
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x16, 1 # SDModel boundary_value: integer boundary operand
addiw x14, x16, -786
fminm.s f15, f13, f20
csrrs x15, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x20, x19, (x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x20, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x15, rne
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x13, 35
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x15, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f17, f14, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x17, x17
li x18, -1 # SDModel boundary_value: integer boundary operand
sra x18, x18, x18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f20, f19, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2191830453 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2264180549 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f17, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f15, f14, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f20, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fminm.d f18, f16, f16
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f14, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f15, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x13, x16
li x20, 0 # SDModel boundary_value: integer boundary operand
min x13, x20, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f17, f13, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x14, x18, x18
li x19, -1 # SDModel boundary_value: integer boundary operand
sra x20, x19, x19
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x19, x20, x20
c.li x20, 9
fmadd.s f17, f15, f20, f20, dyn
csrrs x16, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x14, x20
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x15, 1 # SDModel boundary_value: integer boundary operand
bseti x20, x15, 49
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x13, x13, 26
csrrwi x15, dcsr, 11
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x13, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 4(x10)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.aq x19, x20, (x11)
li x13, 1 # SDModel boundary_value: integer boundary operand
sraiw x18, x13, 19
li x17, 0 # SDModel boundary_value: integer boundary operand
binv x15, x17, x17
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f19, f20, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x15, x17, 329
li x18, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x18
csrrs x16, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sra x19, x14, x18
li x15, 0 # SDModel boundary_value: integer boundary operand
sllw x19, x15, x16
fence.i
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x15, dyn
csrrs x19, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x16, dyn
csrrs x17, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
bclr x19, x17, x18
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x16, x14
fli.d f20, 32768.0
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x15, 28
fltq.s x19, f14, f17
csrrs x14, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.rl x17, x14, (x12)
li x18, 0 # SDModel boundary_value: integer boundary operand
ctzw x17, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f17, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.d f14, f18, f18
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f17, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x18, rmm
csrrs x18, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x18, x14, 5
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x17, 12(x10)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x16, x17, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f14, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f17, f18, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f17, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f15, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x16, x14, (x11)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x15, x19
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x17, 12(sp)
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 14(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x14
csrrs x13, fflags, x0
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f13, 12(x10)
csrrs x18, fflags, x0
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 2(x12)
csrrs x16, fflags, x0
c.nop
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f20, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f18, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fleq.s x18, f20, f16
csrrs x15, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x15, x14, 17
li x11, 2415919066
li x15, 1 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x15, x15, (x11)
fmadd.s f16, f18, f18, f19, rup
csrrs x17, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x14, 16(sp)
csrrci x14, dcsr, 20
c.nop
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f13, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x15, x13, x20
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x15, x19, (x8)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x17, x13, 188
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x15, 11(x11)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x15, x13
li x15, -1 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x20, 12(sp)
li x19, -1 # SDModel boundary_value: integer boundary operand
sltu x18, x19, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f16, f13, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x17, x18, x18
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x16, x19, x18
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x19, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x16, x20, 54
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x19, 2(x10)
csrrsi x14, time, 3
c.li x15, -27
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x20, x15
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x15, 47
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
orc.b x15, x13
li x15, 1 # SDModel boundary_value: integer boundary operand
xor x15, x15, x19
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x13, x15
fence or, irw
li x18, 0 # SDModel boundary_value: integer boundary operand
slliw x16, x18, 24
li x15, 1 # SDModel boundary_value: integer boundary operand
orc.b x13, x15
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x14, 18
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x19, x14, (x10)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x20, x18, (x9)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f17, f15, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x20, x15
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x13, 8(sp)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
bclr x13, x20, x17
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 4(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f14, f20, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 0(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
binv x15, x15, x16
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x19, 11(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f20, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x14, x14
li x20, 1 # SDModel boundary_value: integer boundary operand
c.addiw x20, 24
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x17, x16, (x12)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x17, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f16, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclri x17, x15, 22
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x16, x18, x19
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x15, x13, 278
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x17, dyn
csrrs x15, fflags, x0
fmaxm.d f13, f14, f19
csrrs x19, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srli x13, 16
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x19, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f19, f18, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f19, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f16, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f17, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x20, x16, (x9)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x20, rne
csrrs x16, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
slli x17, x19, 23
fence.i
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x19, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f18, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x13, x15, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 3288126905 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f17, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f19, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x20, x13
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x18, x19, x18
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f18, f13, f16, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f13, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
slliw x15, x16, 11
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x20, x17, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f16, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
binvi x20, x14, 15
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f18, f17, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x18, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f14, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.li x13, -10
li x10, 2415919068
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x19, x18, (x10)
fsgnjn.s f19, f18, f18
csrrs x16, fflags, x0
fltq.d x17, f14, f19
csrrs x16, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
srl x14, x19, x20
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x16
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x20, x16, (x9)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x13, 8(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f14, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 4441379364342977863
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x20, cycle, x20
li x8, 2415919036
li x15, 1 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x15, x15, (x8)
li x15, -1 # SDModel boundary_value: integer boundary operand
bclr x13, x15, x20
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 12(x8)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x13, 58
li x13, -1 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f20, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f17, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x13, 4(sp)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x17, x18, (x10)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x16, x15, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f19, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 13(x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 0(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x19
csrrs x14, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
mulhu x13, x19, x17
li x16, 0 # SDModel boundary_value: integer boundary operand
srl x16, x16, x15
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x15, 4
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
minu x17, x14, x18
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x20, x15, 8
c.nop
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x15, x15, x15
fleq.d x14, f18, f19
csrrs x18, fflags, x0
li x8, 2415919058
li x17, 0 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x17, x20, (x8)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x18, x13, (x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f18, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f18, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.s f14, f17, f15
csrrs x20, fflags, x0
li x13, 8182052797279221106
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x15, instret, x13
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x19, x20, x20
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
slti x19, x17, -334
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f19, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmaxm.s f13, f17, f15
csrrs x19, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x13, x14, (x8)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x15, x13, -1413
fltq.d x14, f14, f17
csrrs x17, fflags, x0
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 11(x9)
csrrs x15, fflags, x0
fmax.d f15, f15, f15
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x15, x14, 9
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f13, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x19, x15, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f18, f14, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x14, x20, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f13, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x13, x14
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x14, x14
li x16, -1 # SDModel boundary_value: integer boundary operand
sllw x13, x16, x20
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x18, x18
li x18, 1 # SDModel boundary_value: integer boundary operand
binvi x14, x18, 28
li x12, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 11(x12)
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f16, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
or x17, x14, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f15, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x13, 43
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x19, x15, (x12)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x13, x20, x13
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x17, x20
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x13, x18, 1236
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x13, x14, (x10)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x19, 4
li x19, -1 # SDModel boundary_value: integer boundary operand
srli x13, x19, 12
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 8(x10)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x15, x14, 17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f13, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
minu x17, x14, x15
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x17, x13, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f14, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x14, x17, (x8)
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x20, x16
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f16, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f18, f17, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x13, x17, 17
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x16, x13, (x12)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x19, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x17, x16
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x13, x19, x19
fence.i
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x15, x15, (x9)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x13, x17, x14
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x15, 29
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 4(sp)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
bset x18, x20, x19
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x14, 14
c.lui x14, 0x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x14, x15, x18
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x16, x18, x13
li x14, 0 # SDModel boundary_value: integer boundary operand
add.uw x18, x14, x17
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x16, 16(x8)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x15, x18
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x17, x13, (x9)
fence.i
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 16(x9)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x20
csrrs x19, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x20, x20, x20
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x14, rtz
csrrs x17, fflags, x0
fli.s f17, 2.0
csrrs x14, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x15, x17, 806
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x20, x17, 2
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x18, x19
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 4(sp)
fence.i
li x19, 1 # SDModel boundary_value: integer boundary operand
bclri x18, x19, 60
li x17, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x17
csrrs x18, fflags, x0
fence.i
fence.i
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f13, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x19, 57
fence rw, i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x15, x15, x14
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x14, x20, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f20, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
mulhsu x19, x16, x16
li x18, 0 # SDModel boundary_value: integer boundary operand
addi x16, x18, -1424
lui x13, 73728
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f19, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
slli.uw x16, x19, 20
fltq.d x16, f15, f13
csrrs x17, fflags, x0
fence.i
fence io, io
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
ctz x20, x20
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
mul x13, x14, x17
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x19, x16, (x12)
fleq.s x18, f19, f17
csrrs x16, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x16, rmm
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f19, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x16, x19, x20
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x18, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f13, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 16(x11)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x14, x18
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x13, x20
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 16(sp)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x20, x17, -1570
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 5(x8)
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x15, x20
fli.d f18, 1.75
csrrs x18, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclri x18, x14, 62
li x12, 2415919051
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x20, x13, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f18, f15, f18, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.d f17, 3.0
csrrs x16, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x19
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f16, f15, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f16, f13, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x15, dyn
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x20, x15, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x15, f17, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x18, x16
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x19, 16(sp)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x19, x17, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f19, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x14, 19
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x16, x13, x14
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1827723063 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1771171564 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f16, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x19
csrrs x18, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
and x14, x19, x18
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x16, x16, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f20, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x20, x17, x19
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d x18, x19, (x10)
fence.i
li x16, 1 # SDModel boundary_value: integer boundary operand
sraw x17, x16, x15
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x20, x13, x13
fminm.d f13, f19, f20
csrrs x19, fflags, x0
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x11)
li x16, -1 # SDModel boundary_value: integer boundary operand
sraiw x17, x16, 13
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x11)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x16, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x17, 3(x10)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x16, x16, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f16, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.d f15, f18, f18
csrrs x13, fflags, x0
c.ebreak
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x18, x16, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f17, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.nop
fminm.d f15, f20, f16
csrrs x15, fflags, x0
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x20, x15, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f19, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x14, x19, x20
li x15, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x15, x13
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.rl x17, x16, (x10)
fminm.d f18, f17, f19
csrrs x17, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f13, f15, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x13, 1(x11)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x20, x17, (x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f16, f19, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x17, x17
fence.i
li x16, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x16, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f18, f19, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x19, x15, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f20, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f14, f13, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
bset x20, x18, x19
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d x13, x14, (x11)
fleq.d x20, f13, f19
csrrs x14, fflags, x0
fltq.d x18, f19, f16
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f17, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 15(x10)
fltq.d x15, f18, f15
csrrs x18, fflags, x0
li x19, 5720554835055473393
li x19, 0 # SDModel boundary_value: integer boundary operand
csrrc x17, cycle, x19
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x18, x13, 1247
li x20, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x20, x15
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x13, x15
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x15, x14
li x15, -1 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x19, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f14, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x16, x20, x15
csrrci x20, dscratch0, 18
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
slti x20, x17, 898
li x17, -1 # SDModel boundary_value: integer boundary operand
mulhu x17, x17, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f20, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpopw x14, x16
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x18, dyn
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 8(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1080776923 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f14, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
maxu x16, x20, x17
li x19, 81
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x19, fcsr, x19
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
clz x18, x17
fmaxm.d f14, f18, f17
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
clzw x15, x14
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x18, x14
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x11)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
subw x17, x13, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f16, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 11(x10)
c.nop
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x15, x14, x20
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x15, x16, 835
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x13, x15, x13
li x11, 2415919044
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x13, x19, (x11)
fence.i
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x18, x13, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x19, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x15, -3
li x14, 1 # SDModel boundary_value: integer boundary operand
srai x17, x14, 43
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 3(x11)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x17, x13, (x10)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x17, x19, x14
li x20, -1 # SDModel boundary_value: integer boundary operand
add x18, x20, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f15, f19, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f17, f13, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 14(x11)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binvi x19, x17, 63
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f14, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 0(x8)
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 11(x11)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x19, x16, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f14, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x19, x13, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f18, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x15, x18
fsgnj.s f15, f18, f18
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f16, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x13, rdn
csrrs x13, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
c.mv x14, x16
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x19, x18
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x20, x20, x17
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x13, x16
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d x18, x17, (x11)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x15, x19, (x10)
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x15, rdn
csrrs x19, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
cpop x14, x17
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x20, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x14, x13, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 6348627054534004213 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f13, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
slli.uw x13, x17, 20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f13, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sra x18, x18, x14
c.lui x15, 0x18
li x15, 1 # SDModel boundary_value: integer boundary operand
xor x15, x15, x17
fleq.d x16, f18, f20
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f15, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f13, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
clz x18, x19
li x14, 0 # SDModel boundary_value: integer boundary operand
mulhsu x16, x14, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f14, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x14, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x20, x14, 294
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x13, x17, x18
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpop x15, x18
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x14, x19, (x11)
fleq.d x16, f16, f17
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f18, f17, f15, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x16, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f17, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x14, 1(x9)
li x14, 0 # SDModel boundary_value: integer boundary operand
addw x19, x14, x13
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divu x15, x19, x14
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x16
csrrs x16, fflags, x0
fminm.d f17, f17, f16
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x18, x13, x13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.b x20, x15
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x20, x15, (x8)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sub x15, x15, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x14, x14, x14
li x12, 2415919071
li x18, 1 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x18, x13, (x12)
fleq.s x19, f14, f20
csrrs x17, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x16, rne
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f18, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f18, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x18, dyn
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x17, x15
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x16, x17, 53
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x20, x15, (x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f16, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f15, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.d f16, f19, f20
csrrs x20, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x15, x17, x16
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x16, x15, x19
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x15, x13, (x10)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x18, 8(sp)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x13, x17, 31
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f13, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x18, x18, 27
fmsub.s f13, f18, f18, f14, rup
csrrs x13, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
mul x19, x20, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmaxm.s f20, f20, f14
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x14, 26
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x15, 2
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sll x20, x16, x13
li x16, 1 # SDModel boundary_value: integer boundary operand
srliw x18, x16, 16
fminm.s f18, f18, f16
csrrs x17, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x20, x18, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f14, f18, f17, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
lui x16, 839680
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
andi x16, x13, -1420
c.lui x14, 0x12
fence.tso
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 16(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mul x20, x16, x18
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x19, x20, x16
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x16, x20, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x13, x14, (x8)
li x10, 2415919065
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x17, x19, (x10)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x17, x13, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x14
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f15, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x19, x13, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4042572989 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f17, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 6(x10)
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