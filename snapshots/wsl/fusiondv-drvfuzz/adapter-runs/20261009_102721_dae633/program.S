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
li x13, 0x69453755c040f1b8
li x14, 0xc4051b17e515677f
li x15, 0x3ad5068b7893c4bb
li x16, 0x44402df7c5964811
li x17, 0xc863c55f60ee6e11
li x18, 0xe345c1a6555489b2
li x19, 0xe46ccb85af8daafb
li x20, 0x64ce9591e005f23f
li x8, 0x9689df4facc3f4c8
fmv.d.x f13, x8
li x8, 0xea43da9b276aae83
fmv.d.x f14, x8
li x8, 0x32632a3106477f56
fmv.d.x f15, x8
li x8, 0x8002b90532dbac9
fmv.d.x f16, x8
li x8, 0x53759b9ccdd6f958
fmv.d.x f17, x8
li x8, 0xbca1965be33aff73
fmv.d.x f18, x8
li x8, 0x4eb2990a25976fcb
fmv.d.x f19, x8
li x8, 0x7ebfe7bc05a70cd1
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xfef28107be479404
sd x10, 0(x9)
li x10, 0xff44d0373b8e5025
sd x10, 8(x9)
li x10, 0x365db211343d438c
sd x10, 16(x9)
li x10, 0xb408d43e1a27dc9b
sd x10, 24(x9)
li x10, 0x617d4c09d233c1
sd x10, 32(x9)
li x10, 0x967d3b80485db764
sd x10, 40(x9)
li x10, 0x18315aa1bf586363
sd x10, 48(x9)
li x10, 0x2284eb05826e610
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.d.x f18, x16
csrrs x17, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
slli.uw x19, x14, 56
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x18, x13, (x12)
li x11, 2415919053
sb x16, 11(x11)
li x2, 2415919051
c.ldsp x18, 16(sp)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x20, x13
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x17, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f19, f16, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
mulhu x14, x20, x15
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x17, x16
li x11, 2415919049
amoxor.d.rl x18, x13, (x11)
fli.d f17, 65536.0
csrrs x14, fflags, x0
divw x13, x18, x14
li x12, 2415919041
amoxor.d.aqrl x14, x15, (x12)
fleq.d x17, f16, f19
csrrs x13, fflags, x0
c.xor x14, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
sra x16, x15, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f17, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
fsqrt.s f15, f19, dyn
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2812597132 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2835852817 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f20, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmaxm.d f18, f16, f18
csrrs x19, fflags, x0
fcvt.s.w f16, x17, rne
csrrs x20, fflags, x0
li x8, 2415919061
lb x13, 13(x8)
c.srai x15, 5
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
or x15, x20, x15
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.aq x15, x13, (x9)
li x8, 2415919063
c.ld x13, 0(x8)
remu x14, x13, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f15, f19, f17, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f19, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
srliw x15, x19, 13
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x18, x18, x19
li x17, 0 # SDModel boundary_value: integer boundary operand
sext.h x16, x17
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x18, x20, (x10)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x19, x20, x18
slti x14, x17, 763
fcvt.s.d f20, f16, rdn
csrrs x20, fflags, x0
c.add x20, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
bclr x14, x15, x18
sh1add.uw x19, x16, x17
fltq.d x14, f20, f19
csrrs x19, fflags, x0
li x9, 2415919046
c.sd x15, 0(x9)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x16, x13, (x11)
li x15, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x15, x18
c.li x20, 7
fadd.d f14, f13, f18, rup
csrrs x18, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x20, 62
and x17, x14, x19
li x19, 1 # SDModel boundary_value: integer boundary operand
c.add x18, x19
fence.i
fsqrt.s f20, f20, dyn
csrrs x17, fflags, x0
c.slli x16, 29
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 4(sp)
srlw x20, x14, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f14, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fsqrt.d f19, f14, rne
csrrs x17, fflags, x0
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x20, 10(x10)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
max x18, x18, x17
c.slli x15, 34
li x17, 1 # SDModel boundary_value: integer boundary operand
addw x20, x17, x13
fminm.d f20, f19, f20
csrrs x15, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
ctz x19, x15
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 8(x8)
csrrs x17, fflags, x0
slti x16, x15, 1794
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f17, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 2(x9)
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
sh2add x18, x18, x16
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x15, x14, -956
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x17, x20, 0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x16, x17
li x11, 2415919068
amoor.w.aqrl x14, x18, (x11)
fadd.s f15, f13, f13, rup
csrrs x18, fflags, x0
sext.b x13, x15
li x11, 2415919037
fld f14, 8(x11)
csrrs x16, fflags, x0
c.lui x13, 0xb
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 8(x9)
li x14, -1 # SDModel boundary_value: integer boundary operand
slti x17, x14, -1010
fcvt.lu.d x15, f17, rup
csrrs x14, fflags, x0
srli x16, x19, 10
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 7(x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f20, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
srliw x19, x18, 5
froundnx.s f13, f16, rdn
csrrs x16, fflags, x0
fence.tso
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x18, x14
fltq.d x16, f13, f20
csrrs x18, fflags, x0
bseti x16, x15, 11
mulhsu x13, x20, x19
fmsub.s f18, f14, f14, f13, dyn
csrrs x15, fflags, x0
orc.b x16, x16
addiw x17, x19, -1331
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x14
csrrs x15, fflags, x0
fence.i
fcvt.wu.s x17, f16, rmm
csrrs x13, fflags, x0
ctz x15, x15
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x17, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f18, f17, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919064
sb x18, 4(x9)
li x11, 2415919062
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x15, x15, (x11)
fminm.s f19, f16, f18
csrrs x17, fflags, x0
fminm.s f13, f16, f13
csrrs x16, fflags, x0
c.addi16sp sp, 16
add x20, x14, x17
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d x20, x19, (x11)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x16, x14, 26
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f14, f17, f14, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
sext.h x19, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f18, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence ir, ior
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x16, 13(x12)
sraiw x17, x17, 14
li x11, 2415919034
amomaxu.d x15, x15, (x11)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 16(sp)
fence.tso
fmv.x.w x19, f20
csrrs x20, fflags, x0
fltq.s x20, f16, f13
csrrs x13, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
cpop x14, x16
li x14, 0 # SDModel boundary_value: integer boundary operand
bclr x15, x14, x16
c.slli x14, 61
fround.s f14, f17, dyn
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
binvi x20, x16, 0
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 11(x11)
csrrs x15, fflags, x0
fmax.s f16, f19, f16
csrrs x19, fflags, x0
fli.s f20, 0x1.0p-3
csrrs x15, fflags, x0
flt.d x18, f20, f16
csrrs x20, fflags, x0
addi x18, x16, -1788
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x16, x13, (x11)
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 12(x11)
lui x16, 557056
xori x13, x14, 739
fadd.d f18, f16, f19, dyn
csrrs x14, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x14, x14, 28
mulw x19, x18, x16
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 7(x12)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x19, x15, (x11)
c.lui x16, 0xfffe2
fsub.d f19, f14, f14, dyn
csrrs x20, fflags, x0
fround.d f18, f13, rne
csrrs x16, fflags, x0
fmin.s f14, f18, f18
csrrs x20, fflags, x0
fmv.x.d x16, f13
csrrs x13, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
add x13, x15, x17
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 4(x11)
li x9, 2415919042
lwu x20, 2(x9)
remuw x15, x18, x20
li x14, -1 # SDModel boundary_value: integer boundary operand
orc.b x18, x14
c.nop
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 12(x12)
fadd.s f13, f17, f14, rdn
csrrs x20, fflags, x0
cpopw x14, x18
fcvtmod.w.d x19, f18, rtz
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slt x14, x14, x19
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x15, x14, x20
fmadd.d f18, f17, f16, f16, rmm
csrrs x13, fflags, x0
fence.i
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x18, rmm
csrrs x14, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x17, x14, (x11)
srli x13, x15, 34
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x16, x20, -96
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fli.s f17, 1.25
csrrs x14, fflags, x0
c.srai x14, 20
li x8, 2415919047
lbu x17, 6(x8)
fnmadd.d f19, f17, f13, f13, dyn
csrrs x13, fflags, x0
add.uw x19, x16, x19
fence.i
li x10, 2415919044
amoand.w.aqrl x17, x18, (x10)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x13, x15, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x18, x14
clz x13, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1046696674563954933 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -246294677152997385 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f14, f13, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 319660487 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4114935798 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f15, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919053
amominu.w.aqrl x14, x15, (x9)
binv x20, x13, x20
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f16, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.d f19, f13, f18
csrrs x15, fflags, x0
sext.h x17, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x20, x14, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2689340566650970929 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f15, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919053
amoxor.w.rl x18, x14, (x11)
fround.s f20, f20, rup
csrrs x19, fflags, x0
li x11, 2415919039
amoxor.w x13, x13, (x11)
fsgnjx.d f14, f14, f14
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x20, x15, -1863
li x8, 2415919041
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x20, x15, (x8)
fcvt.lu.s x19, f14, rtz
csrrs x13, fflags, x0
fcvt.w.d x20, f18, dyn
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f18, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fleq.s x15, f14, f15
csrrs x16, fflags, x0
zext.h x16, x14
c.li x15, 30
binv x13, x19, x15
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x16, x16
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x17, dyn
csrrs x17, fflags, x0
slliw x17, x13, 10
fsub.d f18, f14, f18, rmm
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f15, f18, f17, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
binvi x18, x15, 33
li x17, -1 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x17, x20
li x8, 2415919041
lwu x14, 4(x8)
fence.i
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x15, 8(sp)
li x8, 2415919054
amomin.w.aq x13, x15, (x8)
fcvt.d.l f17, x19, dyn
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f13, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
sltu x14, x15, x16
li x10, 2415919062
lw x18, 3(x10)
sh3add.uw x14, x19, x14
binv x18, x15, x19
fence.i
li x11, 2415919049
amomaxu.d.aq x13, x13, (x11)
fsgnjx.d f16, f19, f19
csrrs x16, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x15, x20, (x11)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x13, x13
c.addw x14, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fli.s f15, -1.0
csrrs x16, fflags, x0
fltq.d x18, f17, f20
csrrs x18, fflags, x0
li x11, 2415919054
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x18, x19, (x11)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x13, x18, x14
fmadd.s f20, f17, f18, f19, rne
csrrs x13, fflags, x0
fsgnj.s f19, f17, f14
csrrs x19, fflags, x0
li x8, 2415919035
flw f14, 1(x8)
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f17, f19, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x19, x13
andi x13, x17, -318
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f15, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
divw x16, x19, x15
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x16, x18, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmul.s f19, f19, f13, rdn
csrrs x17, fflags, x0
srliw x17, x15, 29
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x14, x20, (x12)
li x2, 2415919049
c.swsp x13, 8(sp)
li x2, 2415919045
c.ldsp x18, 0(sp)
fence irw, iw
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
srai x19, x14, 26
cpop x13, x18
fmsub.s f17, f15, f16, f19, rup
csrrs x16, fflags, x0
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x13, x18
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srai x14, 21
li x2, 2415919034
c.ldsp x18, 0(sp)
fsgnj.d f16, f18, f16
csrrs x13, fflags, x0
sh1add x15, x16, x15
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x13, x16
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
add x17, x14, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f15, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
fmin.d f13, f14, f20
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f14, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f19, 5(x11)
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f20, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x13, x14, -1386
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f16, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x10, 2415919064
amoand.w.rl x18, x14, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 0(x9)
csrrs x19, fflags, x0
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x9, 2415919046
fld f20, 6(x9)
csrrs x18, fflags, x0
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f13, 10(x9)
csrrs x17, fflags, x0
fcvt.wu.s x13, f18, rmm
csrrs x18, fflags, x0
li x10, 2415919033
amomax.d.aq x17, x13, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4309869180429672390 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f18, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fltq.s x14, f20, f13
csrrs x13, fflags, x0
bseti x19, x17, 11
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x18, x17
fnmsub.d f16, f18, f14, f15, dyn
csrrs x13, fflags, x0
xori x19, x18, 850
li x15, -1 # SDModel boundary_value: integer boundary operand
max x19, x15, x16
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x19, x17, 14
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
and x13, x15, x14
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x13, -30
fmul.s f20, f19, f18, rne
csrrs x17, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f13, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.mv x16, x16
fmul.d f17, f17, f19, rne
csrrs x16, fflags, x0
add.uw x19, x19, x15
fmadd.s f18, f19, f15, f15, rdn
csrrs x17, fflags, x0
srai x19, x14, 40
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binv x17, x18, x16
fli.d f17, 8.0
csrrs x15, fflags, x0
li x2, 2415919056
c.sdsp x19, 16(sp)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x20, x18, 23
addw x15, x14, x14
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 13(x8)
li x13, 1 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
mulhsu x15, x17, x20
fltq.d x17, f14, f17
csrrs x14, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
mulhsu x17, x18, x14
fmul.d f15, f14, f14, rtz
csrrs x15, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x19, x19
c.addi16sp sp, 16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
divw x13, x15, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f18, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x18, x20, x18
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x17, dyn
csrrs x13, fflags, x0
fence.i
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d x13, x13, (x8)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x17, x17, x17
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x17, x17, x20
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.aq x18, x16, (x10)
c.nop
fli.d f17, 0.4375
csrrs x18, fflags, x0
remw x18, x17, x13
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x13, x15, x20
li x11, 2415919037
sd x20, 12(x11)
bclr x20, x15, x13
li x14, 1 # SDModel boundary_value: integer boundary operand
binvi x13, x14, 22
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f18, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
slli x16, x15, 51
slt x20, x15, x16
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x17, 12(sp)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x17, x16, 43
fadd.s f13, f16, f13, rne
csrrs x20, fflags, x0
fence.i
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srai x13, x17, 17
fround.d f17, f19, dyn
csrrs x17, fflags, x0
mul x19, x13, x17
fadd.s f16, f17, f19, dyn
csrrs x19, fflags, x0
li x10, 2415919069
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x13, x13, (x10)
li x20, 1 # SDModel boundary_value: integer boundary operand
sext.h x13, x20
li x8, 2415919066
c.ld x14, 16(x8)
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 4(sp)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x18, x18, 6
fle.d x17, f14, f14
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f15, f16, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
max x14, x14, x13
ctz x20, x14
fsgnjx.d f18, f13, f15
csrrs x20, fflags, x0
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 4(x10)
addi x20, x15, 1482
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x20, x19, 56
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
srli x18, x18, 36
fence.i
bext x14, x17, x19
fmul.s f16, f13, f17, rup
csrrs x13, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x16, -19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f18, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.sub x13, x15
fence.tso
li x12, 2415919044
amoxor.d.aq x17, x14, (x12)
fle.d x13, f13, f15
csrrs x13, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
minu x18, x20, x19
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x15, rtz
csrrs x16, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
bexti x13, x20, 26
c.ebreak
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x19, x15, x13
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 15(x11)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
bext x15, x13, x13
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x15, x13, x14
sraiw x18, x13, 14
fltq.s x13, f18, f13
csrrs x20, fflags, x0
fmaxm.d f17, f18, f14
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f14, f15, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrci x14, dscratch1, 29
li x8, 2415919072
amoand.w x15, x14, (x8)
froundnx.s f20, f14, dyn
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sra x18, x13, x20
c.sub x15, x15
fcvt.wu.d x14, f15, rdn
csrrs x15, fflags, x0
fcvt.s.wu f20, x13, dyn
csrrs x17, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
mulhsu x15, x18, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
andi x20, x15, 1811
fminm.s f18, f18, f13
csrrs x20, fflags, x0
orc.b x13, x14
slt x16, x17, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f20, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fclass.d x19, f20
csrrs x14, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x15, x19, x17
sltu x18, x20, x17
li x9, 2415919052
sd x17, 15(x9)
fmaxm.d f19, f18, f15
csrrs x19, fflags, x0
fmv.w.x f14, x15
csrrs x19, fflags, x0
fence.i
c.srai x15, 43
fcvt.s.wu f17, x15, rup
csrrs x16, fflags, x0
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f19, 15(x11)
csrrs x19, fflags, x0
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x14, x20
fcvt.d.w f16, x17
csrrs x17, fflags, x0
fclass.s x18, f16
csrrs x20, fflags, x0
li x10, 2415919058
amoxor.d.rl x20, x14, (x10)
li x11, 2415919068
amoxor.d.aq x20, x20, (x11)
srliw x15, x14, 17
fle.s x19, f14, f18
csrrs x15, fflags, x0
fence.i
li x16, -1 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x16, x16
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x14, 14(x8)
fmsub.s f14, f16, f16, f16, dyn
csrrs x16, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
slliw x14, x18, 31
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x14, rne
csrrs x16, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x17, x16
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x14, x19, x18
li x12, 2415919065
amomin.d x15, x18, (x12)
li x9, 2415919052
amomaxu.d.aq x20, x17, (x9)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x13, x20
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x15, 3(x10)
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 9(x10)
csrrs x20, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x14, x16
li x17, 0 # SDModel boundary_value: integer boundary operand
sraiw x16, x17, 13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f17, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 12(x11)
divuw x20, x15, x16
c.srai x15, 40
c.ebreak
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f19, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmadd.d f18, f19, f20, f16, rdn
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x13, rdn
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
srai x13, x13, 12
fence.i
fcvt.l.d x20, f15, dyn
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
sraiw x16, x14, 4
fcvt.w.d x15, f16, dyn
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -1973507436123624084 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 6368144187388878900 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f20, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919049
amoand.d x16, x16, (x10)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x14, x17
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x16, x19
li x20, 1 # SDModel boundary_value: integer boundary operand
slli.uw x16, x20, 56
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f20, f15, f17, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919047
lbu x19, 14(x12)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x17, x17, -1629
fli.s f15, 2.5
csrrs x17, fflags, x0
csrrwi x14, dscratch0, 2
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f20, f17, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmv.x.w x19, f17
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence ir, ir
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x15, x15, x20
c.and x14, x13
lui x16, 778240
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x13, x18, x14
li x10, 2415919068
amoor.d x16, x15, (x10)
c.or x14, x15
li x12, 2415919056
fsd f15, 14(x12)
csrrs x14, fflags, x0
mulh x16, x17, x19
fmsub.d f17, f14, f17, f13, rtz
csrrs x16, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x19, x15
li x12, 2415919064
fld f17, 8(x12)
csrrs x18, fflags, x0
li x12, 2415919042
amoswap.d.aqrl x14, x17, (x12)
li x15, -1 # SDModel boundary_value: integer boundary operand
slliw x15, x15, 27
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f14, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fltq.d x20, f16, f20
csrrs x19, fflags, x0
li x15, 1141448664
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x19, dcsr, x15
fence.i
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x15, x17
fcvt.s.lu f20, x13, rne
csrrs x16, fflags, x0
li x9, 2415919065
amomax.d x15, x20, (x9)
rem x14, x15, x17
li x10, 2415919052
lbu x19, 11(x10)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.rl x18, x17, (x10)
csrrsi x16, fflags, 7
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x15, x15, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
sh1add x20, x17, x18
li x18, 1 # SDModel boundary_value: integer boundary operand
and x20, x18, x13
divw x13, x15, x13
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x13, 14
froundnx.s f18, f17, rdn
csrrs x20, fflags, x0
li x12, 2415919065
fld f14, 1(x12)
csrrs x15, fflags, x0
mulw x20, x20, x18
flt.d x20, f14, f19
csrrs x17, fflags, x0
li x11, 2415919034
flw f19, 13(x11)
csrrs x14, fflags, x0
fleq.d x18, f16, f14
csrrs x17, fflags, x0
fcvt.d.w f20, x13
csrrs x15, fflags, x0
li x2, 2415919059
c.swsp x17, 0(sp)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x13, x17, (x11)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x18, dyn
csrrs x19, fflags, x0
li x11, 2415919069
c.ld x13, 0(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f15, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.srli x14, 7
li x14, 0 # SDModel boundary_value: integer boundary operand
c.slli x14, 6
flt.s x16, f20, f19
csrrs x16, fflags, x0
c.add x13, x16
fcvt.d.w f16, x14
csrrs x20, fflags, x0
c.ebreak
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f16, f15, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919064
c.lw x15, 16(x8)
binvi x16, x20, 61
clz x20, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f14, f19, f13, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmv.d.x f17, x13
csrrs x18, fflags, x0
c.or x15, x15
fcvt.s.lu f17, x15, dyn
csrrs x14, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.rl x18, x19, (x12)
fmul.s f18, f14, f14, rmm
csrrs x13, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
mulw x20, x18, x19
fmin.d f14, f14, f14
csrrs x20, fflags, x0
c.li x15, 18
ctz x16, x20
csrrsi x13, dcsr, 3
fsgnjn.d f18, f18, f14
csrrs x17, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x19, x15, x15
slti x16, x16, 300
sll x14, x14, x14
c.addi16sp sp, 16
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 14(x11)
c.andi x15, 8
fle.d x20, f20, f20
csrrs x20, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x19, x20, 35
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x14, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f13, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
add x20, x20, x14
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x13, x16, x15
add.uw x19, x15, x20
li x10, 2415919040
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x20, x15, (x10)
mulhu x16, x15, x19
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x19
csrrs x14, fflags, x0
fle.s x16, f19, f15
csrrs x18, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
srliw x15, x19, 10
fnmadd.d f13, f15, f13, f18, dyn
csrrs x18, fflags, x0
srlw x19, x16, x15
and x19, x17, x15
li x20, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x20
csrrs x13, fflags, x0
fcvt.wu.d x17, f15, dyn
csrrs x18, fflags, x0
mulhu x15, x16, x14
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x18, x17
fcvt.l.d x16, f18, rup
csrrs x18, fflags, x0
li x10, 2415919062
amoswap.w.aqrl x15, x15, (x10)
c.lui x16, 0xffff5
fmul.s f20, f15, f19, rdn
csrrs x13, fflags, x0
fle.s x17, f15, f13
csrrs x14, fflags, x0
li x9, 2415919066
amomin.d.aq x14, x16, (x9)
fmsub.d f18, f15, f14, f16, rmm
csrrs x17, fflags, x0
addw x20, x18, x18
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x13, x14, x18
bext x14, x17, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f16, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x18, x17, (x12)
li x16, -1 # SDModel boundary_value: integer boundary operand
ctz x13, x16
c.lui x14, 0xffffd
li x8, 2415919043
amomaxu.d.rl x15, x20, (x8)
slli.uw x18, x14, 59
fence.i
li x8, 2415919071
sd x17, 8(x8)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x13, x19, (x12)
flt.d x16, f13, f17
csrrs x14, fflags, x0
fli.s f15, 1.25
csrrs x18, fflags, x0
li x8, 2415919040
fsd f17, 8(x8)
csrrs x16, fflags, x0
clzw x15, x20
li x15, 1 # SDModel boundary_value: integer boundary operand
clzw x20, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f19, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.andi x13, -16
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x14, x18, 26
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x17, x20
fsgnjx.s f16, f15, f20
csrrs x19, fflags, x0
li x11, 2415919071
fsd f16, 7(x11)
csrrs x13, fflags, x0
fcvt.s.l f17, x13, dyn
csrrs x18, fflags, x0
li x12, 2415919059
sw x19, 9(x12)
fcvt.d.l f17, x17, dyn
csrrs x16, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x18, x15, -1364
fence iow, ow
fence.i
li x14, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x14
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
max x15, x19, x14
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x15, x14, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 8(x8)
lui x17, 1028096
li x17, -1 # SDModel boundary_value: integer boundary operand
orc.b x17, x17
fmaxm.d f13, f14, f17
csrrs x16, fflags, x0
fcvt.w.d x16, f19, rtz
csrrs x15, fflags, x0
maxu x18, x16, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f15, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919051
sw x18, 8(x9)
clz x19, x16
clzw x20, x18
li x11, 2415919049
li x14, 0 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x14, x13, (x11)
fsub.d f17, f20, f20, rmm
csrrs x16, fflags, x0
fminm.s f13, f14, f15
csrrs x19, fflags, x0
c.sub x15, x14
li x12, 2415919059
amominu.w.aq x17, x15, (x12)
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x18, 2(x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
min x20, x17, x15
li x14, 0 # SDModel boundary_value: integer boundary operand
sraw x18, x14, x13
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x19, x13, (x10)
fcvt.lu.d x18, f19, dyn
csrrs x20, fflags, x0
fmul.d f18, f20, f14, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f18, f20, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fcvt.d.l f13, x13, dyn
csrrs x15, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
sh1add x19, x16, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fli.s f18, 2.5
csrrs x15, fflags, x0
c.andi x14, -2
subw x20, x13, x13
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x20, 4(x8)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x17, 16(sp)
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addi x15, 28
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
fclass.s x19, f18
csrrs x20, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x16, rmm
csrrs x19, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sraw x15, x16, x16
xor x15, x20, x14
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x17, 2(x11)
fsgnj.s f15, f20, f18
csrrs x13, fflags, x0
mulhsu x14, x17, x14
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x18, x13, 1056
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f19, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
feq.d x15, f13, f13
csrrs x15, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x20, x18, 24
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x15, x19, 1805
li x9, 2415919063
c.sw x15, 12(x9)
c.addw x14, x13
li x12, 2415919056
sh x18, 3(x12)
cpop x15, x19
fcvt.s.d f19, f18, rne
csrrs x20, fflags, x0
li x10, 2415919044
li x13, -1 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x13, x14, (x10)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x19, x20
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 2(x9)
fmaxm.d f13, f19, f19
csrrs x19, fflags, x0
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 14(x11)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x20, x19, (x12)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x14, x14, x18
li x11, 2415919033
lw x17, 2(x11)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x19, x19
li x9, 2415919056
lb x18, 3(x9)
fsgnjx.d f19, f18, f14
csrrs x18, fflags, x0
lui x20, 569344
fmsub.s f19, f15, f17, f17, rup
csrrs x13, fflags, x0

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