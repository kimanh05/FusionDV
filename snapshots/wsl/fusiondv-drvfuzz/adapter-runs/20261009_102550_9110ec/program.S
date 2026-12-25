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
li x13, 0xf4e164e90de1b398
li x14, 0x131441582796637b
li x15, 0x15b63d7175e9d9cb
li x16, 0x7a0fd22bdaf9aed8
li x17, 0xe77803cb89e829fc
li x18, 0x2396dba81395b7f2
li x19, 0x9a586c0792e64c6e
li x20, 0x8befd3caa210391d
li x8, 0x38d9c1e5881d3973
fmv.d.x f13, x8
li x8, 0x8fc2dd4d35e1e54d
fmv.d.x f14, x8
li x8, 0x98e11aef83abf7eb
fmv.d.x f15, x8
li x8, 0x48bb60037b54f722
fmv.d.x f16, x8
li x8, 0x6a303cab6b559e1d
fmv.d.x f17, x8
li x8, 0xbbb873fb388013b9
fmv.d.x f18, x8
li x8, 0xe82bcc96d33c3e24
fmv.d.x f19, x8
li x8, 0xdc30f3f632854da0
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6487ef759a36672c
sd x10, 0(x9)
li x10, 0x3446812f4b9ccd85
sd x10, 8(x9)
li x10, 0xc4b0208bdb098b33
sd x10, 16(x9)
li x10, 0x7e19ed2e8c096e05
sd x10, 24(x9)
li x10, 0xa52fc0e1b586c930
sd x10, 32(x9)
li x10, 0x33134f82861fea12
sd x10, 40(x9)
li x10, 0xe00fc942f13eae6b
sd x10, 48(x9)
li x10, 0xf1cee0e137884ff0
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 8(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f20, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f20, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
minu x19, x13, x14
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x13, x14, (x12)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
ctz x14, x16
li x20, -1 # SDModel boundary_value: integer boundary operand
bext x16, x20, x16
fnmsub.s f18, f16, f19, f19, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f17, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x15, x16, -1389
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x19, x20, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x15, x20, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f16, f13, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 6(x12)
fence.tso
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x14, x16, (x12)
li x11, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 5(x11)
csrrs x19, fflags, x0
fence.i
li x18, 0 # SDModel boundary_value: integer boundary operand
addi x20, x18, -1969
fli.d f16, min
csrrs x19, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 8(sp)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x17, x17, (x11)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x20, rne
csrrs x19, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f16, f18, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919067
li x16, 1 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x16, x16, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f14, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
lui x17, 884736
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x17, x15
li x18, 1 # SDModel boundary_value: integer boundary operand
sll x19, x18, x20
li x9, 2415919032
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x17, x15, (x9)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x14
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x20, x14, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f19, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
min x16, x19, x19
li x16, -1 # SDModel boundary_value: integer boundary operand
slti x20, x16, -883
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.aq x16, x14, (x8)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x13, 51
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f14, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.slli x14, 16
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x15, x13, x20
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 8(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f20, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
srai x17, x20, 61
li x8, 2415919051
li x14, 0 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x14, x16, (x8)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x19, x15, (x10)
fence io, irw
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x17, 0(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f15, f16, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f19, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x15, x14, (x8)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x14, x19, x13
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x16, x18
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x16, dyn
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f15, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f18, f15, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x19, x13
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f18, f13, f16, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
add x13, x13, x13
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x17, x19, x17
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x16, x19, x17
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x15, x16, (x12)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x18, dyn
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x18, x19, (x11)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
xori x17, x15, 1948
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -3309834467891258659 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f20, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x14, x14, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f19, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.s f14, f15, f15
csrrs x13, fflags, x0
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x17, 4(x9)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x16, x20, (x8)
li x13, -1 # SDModel boundary_value: integer boundary operand
orc.b x16, x13
fminm.d f20, f13, f16
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f16, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f17, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
lui x18, 1032192
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x14, 1(x10)
c.li x15, 18
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x16, dyn
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f13, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 2838244334563519757
li x20, -1 # SDModel boundary_value: integer boundary operand
csrrs x14, mtval2, x20
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x15, 3
li x14, 1 # SDModel boundary_value: integer boundary operand
orc.b x18, x14
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x18, x13, x14
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
add x17, x20, x17
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f18, 7(x8)
csrrs x16, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x18
csrrs x15, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x15, x18
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 8(x8)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x18, x20, (x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x20
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f18, f19, f14, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x17, x13, x16
li x10, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x17, 1(x10)
c.lui x17, 0x15
fence.i
fnmsub.d f20, f16, f16, f20, rmm
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.nop
li x17, 0 # SDModel boundary_value: integer boundary operand
sra x20, x17, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x17, x17, 9
li x16, 1 # SDModel boundary_value: integer boundary operand
xori x20, x16, 1669
fence w, r
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f16, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.s f14, f20, f17
csrrs x13, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x18, rne
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x17, x14, 54
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x13, x15, x13
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x17, x15
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x15, x18, x17
li x8, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 11(x8)
li x16, -1 # SDModel boundary_value: integer boundary operand
c.addiw x16, 29
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x13, x20, x15
li x14, -1 # SDModel boundary_value: integer boundary operand
sh2add x15, x14, x20
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x20, x17, x13
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x14, x20, x17
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x15, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
min x17, x14, x19
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x17, x19, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f16, f18, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f15, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x18, 16(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f15, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x14, 12(x8)
fminm.s f15, f19, f18
csrrs x15, fflags, x0
c.lui x19, 0xfffef
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x17, -29
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x17, x15, -1497
fleq.d x13, f15, f14
csrrs x18, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x20, x18
li x15, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x15, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f19, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x19, x17, x16
fmin.s f17, f15, f15
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
mulhsu x18, x15, x15
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x19, x19
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x20, x14
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x13, rdn
csrrs x13, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x13, x20, x16
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x18, dyn
csrrs x14, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x15, x19, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f17, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence ir, i
li x18, -1 # SDModel boundary_value: integer boundary operand
bset x15, x18, x16
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 0(sp)
fence.i
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x18, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f15, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x18, x13
fmul.d f16, f13, f13, rup
csrrs x13, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 0(sp)
fminm.s f20, f16, f15
csrrs x17, fflags, x0
fence.i
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 11(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f14, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f19, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
bclr x18, x15, x14
li x20, -1 # SDModel boundary_value: integer boundary operand
minu x20, x20, x19
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x14, 27
li x19, 0 # SDModel boundary_value: integer boundary operand
maxu x20, x19, x14
li x15, 1 # SDModel boundary_value: integer boundary operand
add.uw x17, x15, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919063
li x17, 1 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x17, x15, (x9)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srl x18, x13, x16
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x17, x14, x18
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x13, x13, 1308
li x13, 0 # SDModel boundary_value: integer boundary operand
add.uw x16, x13, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srli x15, 6
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 12(x9)
li x13, -4967150778001846236
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x15, mtval, x13
li x19, 1 # SDModel boundary_value: integer boundary operand
slti x14, x19, 1154
li x19, -1 # SDModel boundary_value: integer boundary operand
cpopw x13, x19
li x15, 0 # SDModel boundary_value: integer boundary operand
srli x15, x15, 21
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f20, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x15, x13, 9
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x18, x16, (x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f17, f13, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x20, x13, (x11)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f13, f14, f13, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x20, x13
li x16, -1 # SDModel boundary_value: integer boundary operand
cpopw x19, x16
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x20, x16, 26
li x18, 0 # SDModel boundary_value: integer boundary operand
addw x13, x18, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f20, f14, f15, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f17, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x19, x14, (x12)
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 12(x10)
li x20, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x20
csrrs x16, fflags, x0
li x8, 2415919055
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x18, x17, (x8)
li x14, -1 # SDModel boundary_value: integer boundary operand
slti x17, x14, -145
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
and x20, x18, x15
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x19, dyn
csrrs x17, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.aq x17, x16, (x8)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x17, 8(sp)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
subw x18, x19, x13
li x18, 1 # SDModel boundary_value: integer boundary operand
ctzw x15, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f16, f20, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.s f18, f18, f20
csrrs x14, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
max x13, x19, x20
li x19, -1 # SDModel boundary_value: integer boundary operand
sllw x15, x19, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f16, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 2(x11)
fli.d f18, 0.625
csrrs x14, fflags, x0
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x15, x16
li x20, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x20, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x20, x18, x20
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x17, x18, x16
li x13, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x13, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
add.uw x16, x18, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f16, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x20, x14
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x15, 11
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x13, dyn
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f18, f19, f18, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 0(x12)
fmin.d f20, f18, f18
csrrs x16, fflags, x0
fsgnj.s f15, f19, f19
csrrs x20, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x20, x13, (x12)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x18, x20, x19
li x8, 2415919045
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x19, x13, (x8)
li x14, 1 # SDModel boundary_value: integer boundary operand
sub x19, x14, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.tso
li x20, -1 # SDModel boundary_value: integer boundary operand
sll x18, x20, x15
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x14, x18, x15
li x8, 2415919071
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x14, x18, (x8)
csrrwi x13, dpc, 14
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x14, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f13, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f20, x19, dyn
csrrs x19, fflags, x0
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f20, 5(x8)
csrrs x17, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x15, x17, -553
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x19, x16, x15
fence.i
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 8(sp)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x19, x17, (x9)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x19, x17, 47
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.rl x19, x14, (x11)
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x16, 4(x8)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f20, f16, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x16, 0(x11)
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 14(x9)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x13, x20, 1763
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f19, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f18, f17, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -3366750422969910099
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x15, mscratch, x17
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x20, x13, x16
fminm.d f16, f15, f19
csrrs x19, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sll x18, x13, x17
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x17, x15
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x14, x16, x18
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f18, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x19, x20, (x8)
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 14(x12)
csrrs x15, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x20, x16, (x8)
li x18, 1 # SDModel boundary_value: integer boundary operand
mulhu x17, x18, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x15, x20, (x11)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
bclr x18, x20, x17
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x16, x13, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x20, rne
csrrs x17, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x14, x17, (x9)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
addw x13, x14, x18
fence.i
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x19, x18, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binv x18, x15, x18
li x19, 1 # SDModel boundary_value: integer boundary operand
slli.uw x14, x19, 18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -4912693512976549501 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 5463642899037277278 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f15, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
slti x13, x19, 1510
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x18, x14
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x19, x17, x17
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x13, rup
csrrs x13, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x19, 0(sp)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x16, x20, x19
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x15, x16, x13
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x14, x13, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f14, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnjx.s f16, f20, f20
csrrs x14, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
ctzw x15, x13
li x17, 0
li x17, 0 # SDModel boundary_value: integer boundary operand
csrrc x14, frm, x17
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x15, x14, x14
li x19, 1 # SDModel boundary_value: integer boundary operand
c.mv x17, x19
c.li x14, -12
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f18, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f20, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 0(sp)
fli.d f14, nan
csrrs x20, fflags, x0
c.ebreak
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x19, 13
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x15
csrrs x15, fflags, x0
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 4(x9)
li x8, 2415919038
li x16, 0 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x16, x13, (x8)
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 12(x10)
c.lui x14, 0x13
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 16(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f20, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f18, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x14, rup
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f14, f17, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fdiv.s f20, f17, f17, rdn
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f13, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpopw x14, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f14, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.li x19, -19
c.li x17, 1
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x16, x14, (x8)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x14, x15
li x13, -1 # SDModel boundary_value: integer boundary operand
sext.h x16, x13
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f19, f17, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.lui x17, 0x14
fsgnjn.d f20, f16, f16
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f20, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x15, rmm
csrrs x18, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x18, x16, 52
fence.i
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x14, x17, x19
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x15, x17, x14
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x19, x14
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
xori x18, x20, -1354
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f18, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 4(x12)
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fmadd.d f19, f17, f20, f20, dyn
csrrs x15, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x13, x17, 8
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 3154056197 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f17, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x17, x17, x18
fli.d f18, 8.0
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f13, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x18, 3(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f16, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919067
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x13, x19, (x12)
li x17, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x17, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f18, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f20, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 12(x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x13, 10
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d x20, x14, (x10)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f16, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x14, 23
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x15, x20, x17
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x16, x14
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clzw x18, x15
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 0(sp)
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 14(x10)
csrrs x19, fflags, x0
fmsub.d f13, f16, f16, f15, rup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f15, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x14, x13, x19
li x15, 0 # SDModel boundary_value: integer boundary operand
min x16, x15, x20
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
bclr x18, x15, x16
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f15, 6(x9)
csrrs x15, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x18
csrrs x19, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
sh2add x15, x17, x20
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x18, 3(x12)
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 16(x12)
c.li x18, -30
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x17, x16, (x12)
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x20, 14(x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f14, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x17, x17, x20
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add.uw x20, x20, x14
fminm.d f16, f13, f14
csrrs x13, fflags, x0
fmin.d f20, f17, f17
csrrs x16, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x14, x15, 1983
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f16, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x19, x18
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x14, x14, -809
fence.i
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x15, x16, x15
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x14, rdn
csrrs x18, fflags, x0
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 5(x12)
li x16, -1 # SDModel boundary_value: integer boundary operand
sra x17, x16, x16
li x9, 2415919059
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x13, x13, (x9)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
ctz x17, x13
fltq.s x14, f19, f18
csrrs x16, fflags, x0
c.li x18, -27
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f16, f17, f19, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f20, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x18, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -2885201931409358078 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f15, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f19, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmsub.s f15, f20, f15, f15, rdn
csrrs x16, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x17, x20, 302
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x18, rmm
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f15, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x18, 9(x12)
li x19, 0 # SDModel boundary_value: integer boundary operand
bseti x20, x19, 57
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f18, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x16, x20, 59
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f15, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 0(x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x15, dyn
csrrs x20, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 16(x11)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x20, x19, 14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3775280906 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 917669142 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f18, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919067
li x18, -1 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x18, x13, (x11)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x14, x20
li x19, -1 # SDModel boundary_value: integer boundary operand
srli x17, x19, 43
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x16, x15, x14
li x13, -1 # SDModel boundary_value: integer boundary operand
mulhu x19, x13, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
lui x19, 811008
li x14, -1 # SDModel boundary_value: integer boundary operand
binvi x19, x14, 51
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x15
csrrs x16, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x15, x13, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 229198693284353601 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f15, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -5353017592906284299 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -2468545846177400576 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f17, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x14, x16, 48
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x14
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 8(x9)
li x18, 1 # SDModel boundary_value: integer boundary operand
bclri x15, x18, 32
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x18, rdn
csrrs x17, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x18, x20, 0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x14, x18, x17
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x20, x18, x15
li x18, 1 # SDModel boundary_value: integer boundary operand
xor x15, x18, x17
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
andi x16, x14, -704
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x20, x13, x18
li x16, -1 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x16, x14
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x17, x20, 28
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
srli x19, x15, 20
fdiv.s f17, f18, f18, rne
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x14, x15, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f20, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x14, x20, (x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f19, f16, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
slli x14, x15, 63
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bset x19, x19, x20
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add.uw x14, x19, x18
fence.i
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x18, dyn
csrrs x20, fflags, x0
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 15(x10)
csrrs x14, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x13, x20, x17
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x20, 7(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x17
csrrs x13, fflags, x0
lui x14, 413696
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x17, 4(sp)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x20, rtz
csrrs x17, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x20, x17
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x20, x20, x18
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 16(x11)
li x10, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 7(x10)
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x16, x14, x18
li x15, 0 # SDModel boundary_value: integer boundary operand
sraiw x17, x15, 25
fence.i
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x20, x18
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 13(x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f20, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x20, x15, (x11)
li x16, -1 # SDModel boundary_value: integer boundary operand
srai x16, x16, 27
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f19, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x16, x15, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f14, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
srliw x15, x13, 5
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x15, x15, 16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f16, f18, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.lui x16, 0xfffe3
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x13, x19
li x19, 0 # SDModel boundary_value: integer boundary operand
ori x18, x19, -652
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x16, rup
csrrs x20, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x13, x15, (x12)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x15, x13, 44
c.ebreak
c.li x17, 8
csrrci x16, mscratch, 9
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x16, x14, x15
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x16
csrrs x20, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x13, x18, x20
c.nop
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 7(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x17, x15, (x12)
li x16, -1 # SDModel boundary_value: integer boundary operand
xori x14, x16, 697
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x17, x19, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 212057924 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f13, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x14, x18, (x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f13, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 12(x11)
li x19, -1 # SDModel boundary_value: integer boundary operand
srlw x17, x19, x16
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x18, x20
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
max x18, x17, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f15, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
orc.b x19, x13
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x13, 10(x11)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x14, x13, (x12)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x14, x13, x18
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x18, x15, x15
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x15, 4(x9)
li x15, -1 # SDModel boundary_value: integer boundary operand
sltiu x20, x15, -709
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x13, x17, x17
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 15(x10)
csrrci x14, mtval, 11
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x19, x16, 43
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srli x20, x16, 16
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 6(x12)
csrrs x20, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x18, 0(sp)
li x16, -1 # SDModel boundary_value: integer boundary operand
binvi x20, x16, 18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f13, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x18, 5(x10)
li x15, 1 # SDModel boundary_value: integer boundary operand
or x18, x15, x19
li x15, 0 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f14, f20, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f20, 16(x11)
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f13, f20, f18, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addiw x13, -31
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x14, 30
fence.i
c.li x14, 13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f19, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
srl x14, x17, x16
li x14, 0 # SDModel boundary_value: integer boundary operand
xori x19, x14, -484
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1502599713 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 124990471 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f20, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x16, x14, x18
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x17, x15
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x17, x17, (x11)
li x12, 2415919044
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x17, x16, (x12)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f16, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x19, x19, x17
c.li x17, 8
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x17, rup
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f18, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f18, f15, f17, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
bexti x14, x15, 5
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x18, x17, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f13, f18, f16, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f16, f19, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x16, 6(x10)
li x20, 1 # SDModel boundary_value: integer boundary operand
mulw x13, x20, x14
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x17
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x20, x14, 13
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 8(x11)
li x13, 0 # SDModel boundary_value: integer boundary operand
ctz x14, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f16, f20, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x14, x13, x16
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x17, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f14, f15, f18, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x13, x16, 753
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x19, x13, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x16, x19, -462
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f18, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x15, x19, -1019
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x18, 2
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x18, x18, (x10)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x15, x16, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f13, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.andi x15, -4
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x19, x14, -1622
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x19, x19, 1379
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x18, dyn
csrrs x13, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x18, x20, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x13, 16
li x19, 0 # SDModel boundary_value: integer boundary operand
sltu x13, x19, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x13, f20, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f20, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x16, 3(x12)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x18
csrrs x19, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x17, x17, (x10)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addiw x15, -24
li x11, 2415919061
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x14, x14, (x11)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x13, x18, 19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f19, f20, f14, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 0(x11)
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x20, x18
fence.tso
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f13, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 8(sp)
fltq.d x14, f18, f17
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x17, x13, x18
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x16, x14, (x9)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f13, f18, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x15, x13, 15
li x9, 2415919070
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x13, x13, (x9)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f17, f14, f13, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f20, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x17, x19, (x11)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sext.h x20, x19
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x20, x16, x14
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x19, x20
fence.i
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x15, -23
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f19, 8(x8)
csrrs x14, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x18, rmm
csrrs x16, fflags, x0
fence.i
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x16, 2(x8)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x20, x14, (x11)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x13, 22
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 12(sp)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x18, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f14, f19, f20, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f16, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x16, x19, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x17, x18, (x10)
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 6(x10)
csrrs x13, fflags, x0
li x8, 2415919065
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x13, x13, (x8)
li x19, 0 # SDModel boundary_value: integer boundary operand
bclr x14, x19, x17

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