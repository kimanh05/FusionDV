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
li x13, 0xee062d320edaff90
li x14, 0x675243c3fa128732
li x15, 0x8c531b5292339c91
li x16, 0x14e0e75fccee7918
li x17, 0x8c2c61824fc6fa27
li x18, 0xb2b114a679a80482
li x19, 0xfd9ceff19b58a9f8
li x20, 0x6f570d9af243a788
li x8, 0xa84a7f4d3dfd1a54
fmv.d.x f13, x8
li x8, 0x27df7bf124961177
fmv.d.x f14, x8
li x8, 0xe0d76195042a5b87
fmv.d.x f15, x8
li x8, 0x437d901aeca5c54b
fmv.d.x f16, x8
li x8, 0xe0604407d31b97ff
fmv.d.x f17, x8
li x8, 0xbf53134bceb032e9
fmv.d.x f18, x8
li x8, 0x5a024acc5bd9cda6
fmv.d.x f19, x8
li x8, 0xced1cafac4305f6f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc759ee30f32ddcb7
sd x10, 0(x9)
li x10, 0x148695ea189c08e2
sd x10, 8(x9)
li x10, 0x51e7559d408f6e4
sd x10, 16(x9)
li x10, 0x48d805bacec139b9
sd x10, 24(x9)
li x10, 0x555324f1ac370cf9
sd x10, 32(x9)
li x10, 0x485ae2e7b160f893
sd x10, 40(x9)
li x10, 0x61973118555503a1
sd x10, 48(x9)
li x10, 0x126972adf5e617d9
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
c.lui x15, 0xffffe
li x18, -1725422626132168417
csrrc x18, dscratch0, x18
mulw x13, x13, x18
csrrci x17, time, 17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x20, x18
li x8, 2415919034
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x15, x17, (x8)
c.nop
li x12, 2415919059
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x18, x17, (x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1428835322 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 852903478 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f17, f20, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f18, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
li x8, 2415919064
c.lw x13, 16(x8)
li x8, 2415919071
amoadd.w.aqrl x19, x16, (x8)
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 14(x9)
li x8, 2415919048
amoxor.d x13, x19, (x8)
fcvt.d.wu f20, x13
csrrs x19, fflags, x0
c.addiw x18, -2
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x18, x16, 12
li x9, 2415919045
lb x20, 8(x9)
fcvt.d.w f16, x15
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919057
amoand.d x14, x15, (x9)
fround.d f17, f14, dyn
csrrs x17, fflags, x0
li x9, 2415919048
amomin.w.aqrl x13, x18, (x9)
max x17, x14, x18
srliw x18, x19, 18
fence.i
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x20, x18, (x9)
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x15, rup
csrrs x15, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x19, x18
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x18, x16, x13
li x15, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x15
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f17, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.lu.d x20, f17, rtz
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f19, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
slti x19, x13, -895
fcvt.wu.s x18, f13, rup
csrrs x16, fflags, x0
c.mv x16, x20
fleq.s x19, f15, f13
csrrs x16, fflags, x0
fence.i
li x11, 2415919067
amoor.d.rl x15, x14, (x11)
li x15, 1 # SDModel boundary_value: integer boundary operand
ctzw x18, x15
flt.d x13, f16, f15
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
slt x18, x14, x15
li x2, 2415919072
c.sdsp x16, 0(sp)
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x13, 12(sp)
fminm.d f16, f14, f17
csrrs x20, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slli x18, x14, 32
li x11, 2415919044
amoadd.d x13, x15, (x11)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x18, x20
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 4(x9)
li x12, 2415919032
lwu x19, 6(x12)
max x18, x14, x16
li x11, 2415919049
fsw f20, 16(x11)
csrrs x14, fflags, x0
fcvt.l.d x15, f14, rdn
csrrs x18, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f13, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.rl x19, x20, (x11)
li x15, -1 # SDModel boundary_value: integer boundary operand
addi x20, x15, 2040
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x18, x20, -137
fence.i
li x8, 2415919044
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x15, x16, (x8)
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f13, 4(x9)
csrrs x14, fflags, x0
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x19, x13
feq.d x16, f17, f16
csrrs x20, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x16, x15, x19
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x14, 16(x12)
li x15, 0 # SDModel boundary_value: integer boundary operand
mulh x15, x15, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f20, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919070
amoswap.w.aqrl x13, x18, (x12)
fmaxm.s f18, f16, f18
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x8, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 9(x8)
bclri x18, x17, 61
fli.s f20, 8.0
csrrs x17, fflags, x0
li x2, 2415919062
c.sdsp x14, 8(sp)
srli x16, x20, 50
div x18, x20, x18
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x20, x19, 34
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fminm.d f14, f17, f19
csrrs x20, fflags, x0
fcvt.w.d x20, f20, rtz
csrrs x13, fflags, x0
sllw x17, x18, x18
fcvt.lu.s x15, f14, dyn
csrrs x16, fflags, x0
li x12, 2415919033
lwu x16, 12(x12)
fcvt.lu.d x13, f20, dyn
csrrs x16, fflags, x0
li x10, 2415919051
sd x17, 1(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f18, f20, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
slti x14, x19, -1494
lui x16, 442368
li x10, 2415919043
amomax.d x16, x15, (x10)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x20, x16, (x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
fmin.s f16, f18, f19
csrrs x15, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x18, 10
fnmsub.s f18, f14, f18, f13, dyn
csrrs x17, fflags, x0
fmsub.s f19, f20, f20, f18, rmm
csrrs x13, fflags, x0
max x13, x16, x19
li x20, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x20, x13
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x17, x17, x16
li x9, 2415919063
amomin.w.aq x13, x15, (x9)
sh3add.uw x16, x18, x16
slliw x15, x20, 0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x14, x17, x20
li x13, 1 # SDModel boundary_value: integer boundary operand
ctzw x14, x13
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x20, rup
csrrs x17, fflags, x0
li x8, 2415919050
c.sw x13, 16(x8)
fsgnjn.d f13, f20, f20
csrrs x14, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
fcvtmod.w.d x19, f18, rtz
csrrs x20, fflags, x0
mul x14, x13, x16
fmsub.d f19, f14, f19, f15, rtz
csrrs x13, fflags, x0
rem x13, x20, x18
c.srai x15, 21
slli x19, x16, 37
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sra x13, x16, x15
or x15, x17, x13
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x19, x18, 27
fence ir, ior
li x9, 2415919036
c.sd x13, 8(x9)
fmul.d f13, f15, f15, rmm
csrrs x14, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
sh1add x20, x13, x15
fmaxm.s f14, f20, f17
csrrs x18, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x13, x16, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919070
amoand.w.rl x17, x17, (x8)
max x20, x20, x20
binvi x19, x13, 3
slti x17, x16, -302
fsqrt.s f18, f20, dyn
csrrs x20, fflags, x0
sllw x20, x16, x17
srai x20, x13, 13
fdiv.d f16, f17, f18, dyn
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f20, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
slli x13, x17, 52
add.uw x17, x20, x14
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 0(x12)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 0(x9)
csrrs x14, fflags, x0
fadd.d f17, f20, f16, dyn
csrrs x16, fflags, x0
sra x16, x17, x20
li x14, 0 # SDModel boundary_value: integer boundary operand
ctzw x20, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f18, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919066
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x15, x13, (x11)
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x20, 10(x8)
c.srli x14, 63
sh2add x20, x13, x20
fence.i
fence.tso
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x16, 5(x8)
fsgnj.s f13, f18, f17
csrrs x15, fflags, x0
fence.i
sext.h x18, x17
fcvt.l.d x17, f16, dyn
csrrs x19, fflags, x0
sra x15, x13, x20
fltq.s x18, f15, f18
csrrs x13, fflags, x0
li x8, 2415919060
c.sd x15, 8(x8)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x17
csrrs x16, fflags, x0
ori x20, x15, -1477
c.srli x15, 3
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f19, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x15, x15, (x12)
li x11, 2415919054
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x19, x19, (x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f15, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnjn.d f15, f19, f18
csrrs x15, fflags, x0
fcvt.lu.d x18, f13, rup
csrrs x14, fflags, x0
sh2add x15, x20, x20
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x14, x14
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f13, 15(x10)
csrrs x18, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x15, x18
bexti x18, x14, 12
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x19, x15, 1768
fcvtmod.w.d x19, f17, rtz
csrrs x14, fflags, x0
clzw x20, x14
fmin.s f13, f19, f18
csrrs x20, fflags, x0
li x17, 22
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x17, fflags, x17
li x14, -1 # SDModel boundary_value: integer boundary operand
ctz x15, x14
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x14, x17
li x18, -1 # SDModel boundary_value: integer boundary operand
mulw x16, x18, x17
c.xor x13, x13
li x2, 2415919066
c.ldsp x13, 8(sp)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f16, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 6(x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f18, f17, f13, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x16, x16
li x11, 2415919042
amoand.w x20, x16, (x11)
fsgnj.d f19, f16, f15
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f14, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmv.d.x f14, x19
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x15, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f18, f16, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x15, x13
sll x19, x20, x18
lui x16, 53248
fmsub.s f19, f15, f15, f19, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f18, f14, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x17, x19, x16
li x15, 0 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919065
c.swsp x18, 4(sp)
li x13, 1 # SDModel boundary_value: integer boundary operand
add x14, x13, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f14, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
mul x17, x19, x19
li x8, 2415919049
amomax.w x16, x13, (x8)
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x20
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 2(x11)
csrrs x17, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x18, x13, (x12)
fclass.s x16, f17
csrrs x13, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x18, x17, 8
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x16, x15, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f19, f20, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919063
flw f20, 0(x8)
csrrs x15, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f13, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x18, x18, x18
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x17
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
cpop x13, x14
sll x13, x20, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f13, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
sh3add x20, x17, x13
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x14, x13
mulhsu x16, x13, x14
lui x19, 40960
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x13, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f19, f14, f17, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919032
amoswap.w.rl x14, x15, (x11)
fcvt.d.w f15, x15
csrrs x19, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x16, x13, x16
fmv.w.x f20, x20
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -9223372036854775807
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrs x16, mcause, x15
fcvt.s.wu f18, x13, dyn
csrrs x15, fflags, x0
fence ir, r
bext x17, x17, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f19, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x13, x14, 1350
srlw x14, x17, x18
bseti x19, x19, 26
bset x20, x20, x16
sltiu x20, x20, -868
ctzw x15, x17
bset x13, x20, x17
sh2add.uw x20, x16, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f18, f17, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
min x19, x20, x13
li x12, 2415919055
lwu x16, 12(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f17, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
sext.b x19, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f16, f15, f19, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fleq.s x15, f17, f14
csrrs x18, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x15, x16
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x19, x17, (x11)
c.addi x18, 14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 425594371 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1815782472 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f13, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
slti x17, x18, -545
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x16, dyn
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1299687433856288605 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 7292066126540619234 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f16, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x19, x20, x15
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
addi x15, x15, -1560
fsub.s f17, f20, f20, rmm
csrrs x17, fflags, x0
fmv.w.x f17, x14
csrrs x13, fflags, x0
fsgnjx.s f13, f17, f19
csrrs x15, fflags, x0
fmadd.s f19, f17, f16, f19, dyn
csrrs x16, fflags, x0
fadd.s f16, f20, f18, dyn
csrrs x16, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
clz x15, x19
slt x20, x20, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f14, f16, f20, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.s f14, f15, f19
csrrs x14, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
binv x19, x16, x20
fcvt.lu.s x20, f20, rdn
csrrs x18, fflags, x0
c.nop
sll x18, x19, x14
addiw x18, x15, -467
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x15, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f18, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.addiw x13, 27
fence w, w
fmin.s f14, f20, f17
csrrs x16, fflags, x0
c.sub x14, x15
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 0(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f18, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fle.d x13, f16, f15
csrrs x17, fflags, x0
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x17, 11(x11)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x19, x17
fcvt.s.l f17, x14, dyn
csrrs x19, fflags, x0
li x12, 2415919038
sh x14, 13(x12)
sra x13, x18, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x18, f13, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
max x17, x17, x15
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x17, x15, x15
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x18, x16, (x8)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
ori x15, x14, -341
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
fsqrt.s f17, f15, rmm
csrrs x14, fflags, x0
fminm.d f20, f14, f19
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2458587780 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f19, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.d f15, f14, f19
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f16, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
fence.i
fcvt.lu.d x16, f17, dyn
csrrs x18, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x18, rup
csrrs x13, fflags, x0
fmaxm.d f16, f14, f15
csrrs x16, fflags, x0
c.nop
li x15, -1 # SDModel boundary_value: integer boundary operand
c.addiw x15, 17
addi x20, x17, 216
ctz x19, x20
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x14, 15
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x14, x16, x19
fmaxm.s f17, f13, f15
csrrs x17, fflags, x0
li x11, 2415919051
sb x17, 1(x11)
divuw x14, x15, x15
c.addi x18, -13
li x9, 2415919038
c.sd x14, 16(x9)
lui x16, 430080
li x9, 2415919039
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x19, x18, (x9)
remu x16, x14, x19
divw x18, x14, x18
fence.i
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x14, x13, x20
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x19, x18, 0
li x12, 2415919044
amomax.d.rl x18, x17, (x12)
li x13, 1 # SDModel boundary_value: integer boundary operand
addiw x17, x13, 1414
fcvt.d.s f18, f15
csrrs x17, fflags, x0
c.addiw x14, 4
fsgnjx.s f18, f15, f20
csrrs x18, fflags, x0
fence.tso
li x9, 2415919070
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x17, x19, (x9)
li x11, 2415919034
c.lw x14, 0(x11)
fence.i
li x11, 2415919039
fsw f16, 15(x11)
csrrs x13, fflags, x0
slli x13, x14, 20
li x13, 0 # SDModel boundary_value: integer boundary operand
c.addi x13, -12
fadd.s f20, f14, f20, rne
csrrs x20, fflags, x0
li x2, 2415919033
c.sdsp x17, 16(sp)
fmul.d f19, f14, f19, rmm
csrrs x18, fflags, x0
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x17, -1 # SDModel boundary_value: integer boundary operand
add.uw x19, x17, x15
c.ebreak
fleq.d x14, f20, f18
csrrs x20, fflags, x0
mulw x14, x18, x18
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addw x17, x17, x14
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 0(sp)
feq.s x20, f15, f20
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x19, x14, -1820
fence w, o
fsqrt.s f20, f14, rmm
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmin.d f14, f17, f19
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x13, 17
sll x17, x18, x17
flt.d x16, f16, f14
csrrs x15, fflags, x0
sh2add.uw x20, x14, x17
fence.tso
fsgnjx.d f13, f13, f18
csrrs x13, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
cpop x15, x13
fence.tso
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x13, x14, (x8)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w x13, x13, (x12)
feq.d x17, f19, f19
csrrs x18, fflags, x0
fltq.s x16, f13, f15
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f18, f19, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x17, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 6853327823403748245 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f19, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x13
csrrs x17, fflags, x0
fnmsub.s f19, f20, f13, f20, dyn
csrrs x16, fflags, x0
mul x20, x20, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f15, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.addi x19, 16
li x9, 2415919043
amomax.w.rl x17, x16, (x9)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w x20, x16, (x8)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x16, x17
fence.i
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 14(x8)
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f20, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x19, x17, (x12)
li x2, 2415919052
c.ldsp x13, 8(sp)
sltu x17, x17, x16
fli.d f16, 256.0
csrrs x16, fflags, x0
froundnx.s f20, f19, dyn
csrrs x18, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x16, x19
fcvt.w.d x15, f15, dyn
csrrs x16, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
minu x19, x16, x19
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x15, x17, 61
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f13, f16, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x15, 11
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x19, x14, x13
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x11, 2415919062
amoadd.d x18, x14, (x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f19, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919044
c.ld x13, 0(x12)
c.lui x14, 0xfffe7
li x14, 50
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x19, fcsr, x14
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x17, x16, 3
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f13, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.add x17, x13
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x9)
fence.i
fcvt.w.d x19, f17, rmm
csrrs x17, fflags, x0
sext.h x20, x19
fence.i
cpopw x18, x20
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
addw x17, x13, x18
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f16, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
srlw x20, x13, x19
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.rl x19, x20, (x9)
remuw x19, x14, x16
fsgnjx.d f16, f19, f17
csrrs x19, fflags, x0
fcvt.d.lu f15, x20, rup
csrrs x14, fflags, x0
li x15, 6751558993913363585
li x15, 1 # SDModel boundary_value: integer boundary operand
csrrc x15, mscratch, x15
fadd.d f19, f13, f15, rne
csrrs x13, fflags, x0
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x13, 10(x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f16, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x16, x13
li x12, 2415919035
ld x20, 14(x12)
slli.uw x19, x14, 44
c.mv x14, x17
maxu x15, x16, x13
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x17, x14, (x11)
add.uw x18, x16, x17
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 12(x11)
li x12, 2415919047
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x17, x18, (x12)
c.add x14, x16
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x13, x15, x18
li x9, 2415919061
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x20, x17, (x9)
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 9(x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f19, f20, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x20, x15, x18
flt.s x18, f13, f16
csrrs x14, fflags, x0
fli.d f19, 0.625
csrrs x18, fflags, x0
fround.d f18, f15, rup
csrrs x19, fflags, x0
fcvt.w.s x16, f14, rup
csrrs x17, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x13, x17, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x13, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f20, f16, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.l.s x15, f16, rmm
csrrs x13, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x13, x17
mulhu x18, x18, x13
sext.h x15, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f18, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -7364379562947340514 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f20, f14, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f20, f14, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
sltiu x16, x20, 143
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x16, x14
fcvt.lu.d x19, f16, dyn
csrrs x14, fflags, x0
li x10, 2415919033
amominu.w x13, x15, (x10)
c.addi x16, -13
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
andi x18, x20, 1177
fence.i
fsqrt.s f18, f17, dyn
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x14, x17, 7
remw x14, x19, x15
fcvt.lu.s x19, f15, rup
csrrs x15, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x16, x16
li x9, 2415919051
fld f14, 4(x9)
csrrs x16, fflags, x0
fmax.d f19, f20, f17
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f17, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmin.d f14, f16, f16
csrrs x14, fflags, x0
fli.s f15, 4.0
csrrs x15, fflags, x0
fli.s f13, 2.0
csrrs x18, fflags, x0
fcvt.s.l f20, x16, rmm
csrrs x19, fflags, x0
mulw x19, x17, x19
fence.i
fence.i
max x16, x18, x18
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x20, x16, 1586
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x15, 31
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x13, 13(x9)
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x20, 1(x8)
fcvt.w.s x15, f14, rtz
csrrs x14, fflags, x0
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 1(x8)
csrrs x14, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x20, x20, x20
fmv.d.x f16, x19
csrrs x19, fflags, x0
fadd.s f13, f16, f13, dyn
csrrs x20, fflags, x0
fsub.d f15, f19, f19, dyn
csrrs x13, fflags, x0
li x18, 8739329637993430892
csrrs x13, dpc, x18
sll x14, x14, x16
fltq.s x16, f15, f19
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
clz x16, x14
li x11, 2415919041
sh x20, 7(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence or, iw
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f18, f17, f18, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
sext.b x15, x20
c.slli x17, 24
bext x13, x13, x19
fcvt.d.l f20, x15, rtz
csrrs x13, fflags, x0
fli.d f16, 0.375
csrrs x18, fflags, x0
bclri x14, x15, 30
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f15, f19, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f19, f16, f20, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmax.s f13, f13, f19
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x13, rup
csrrs x20, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x19, x16, 29
fltq.s x19, f20, f13
csrrs x19, fflags, x0
c.nop
fle.d x14, f13, f13
csrrs x15, fflags, x0
fltq.s x20, f17, f13
csrrs x17, fflags, x0
fcvt.l.d x15, f16, rdn
csrrs x19, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x19, x18, (x10)
fmax.d f17, f17, f15
csrrs x13, fflags, x0
fmv.d.x f14, x14
csrrs x15, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x12)
fminm.d f15, f20, f13
csrrs x13, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 8(x8)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.addw x14, x14
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x20, x20, x17
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x17, 6(x10)
divu x19, x15, x15
fleq.s x13, f16, f14
csrrs x18, fflags, x0
slli x19, x18, 58
div x14, x13, x13
fmin.s f13, f18, f18
csrrs x15, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x19, -4
fcvt.wu.s x14, f14, rdn
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f13, f18, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
slli x15, x16, 1
fltq.s x19, f13, f18
csrrs x17, fflags, x0
fsub.d f16, f18, f20, rup
csrrs x14, fflags, x0
c.add x18, x17
slt x18, x16, x16
sll x13, x18, x13
li x19, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x19
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x16, x17, (x10)
sra x20, x15, x13
fminm.s f18, f17, f18
csrrs x18, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
subw x14, x17, x18
mulh x13, x19, x20
c.addi x14, 7
max x18, x13, x15
c.lui x17, 0xffff9
li x10, 2415919057
fsw f15, 0(x10)
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x17, x13, -1239
li x11, 2415919063
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x15, x17, (x11)
mulhu x18, x17, x16
bclr x15, x15, x19
ctzw x20, x19
fltq.s x15, f18, f19
csrrs x15, fflags, x0
fleq.d x16, f16, f19
csrrs x17, fflags, x0
fcvt.w.s x17, f19, rne
csrrs x14, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 16(sp)
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 11(x10)
fltq.d x16, f19, f13
csrrs x14, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
subw x15, x15, x13
fence.i
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x18, 11(x12)
srai x17, x17, 35
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 4(x10)
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f19, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
slliw x16, x13, 26
li x10, 2415919043
c.sd x14, 16(x10)
li x12, 2415919071
li x19, 0 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x19, x13, (x12)
fence.i
li x9, 2415919053
amoand.d.aqrl x18, x18, (x9)
ori x16, x20, 1655
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x18, 8(sp)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x20, x14, 29
fmadd.d f17, f20, f15, f19, dyn
csrrs x13, fflags, x0
fence.i
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x13, x19, (x9)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x15, x14, (x10)
fmaxm.s f17, f13, f18
csrrs x18, fflags, x0
fmsub.s f14, f16, f16, f17, rne
csrrs x17, fflags, x0
fcvt.w.s x20, f18, dyn
csrrs x18, fflags, x0
li x10, 2415919049
amoor.w.aq x13, x17, (x10)
bext x17, x13, x19
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x20, x19, 56
fcvt.s.lu f14, x20, rmm
csrrs x20, fflags, x0
li x10, 2415919043
amoswap.d x13, x13, (x10)
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 13(x11)
fsgnjx.d f18, f17, f16
csrrs x13, fflags, x0
bclr x20, x13, x19
li x8, 2415919054
amoand.d x18, x19, (x8)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x15, x15
fnmsub.d f16, f15, f16, f16, rtz
csrrs x20, fflags, x0
c.nop
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x18, x18, (x9)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x18, x16, 4
xor x18, x16, x14
mulh x18, x14, x13
csrrci x18, mtval, 5
li x13, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x13, x18
sh3add.uw x17, x15, x18
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x18, x16
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 5(x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f19, f18, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f17, f13, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sraiw x19, x17, 5
divw x16, x16, x19
li x11, 2415919064
amoadd.w.aq x19, x16, (x11)
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919045
ld x20, 15(x8)
fmadd.d f15, f15, f14, f14, rtz
csrrs x18, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x16, rne
csrrs x17, fflags, x0
andi x13, x18, -1109
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f19, f17, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.s.lu f16, x18, rne
csrrs x17, fflags, x0
li x9, 2415919072
sw x14, 2(x9)
divu x17, x20, x20
subw x13, x17, x17
li x19, 0 # SDModel boundary_value: integer boundary operand
ori x14, x19, 1177
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x19, x19
csrrsi x20, fcsr, 22
bext x18, x14, x17
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f15, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x15, x15
max x17, x16, x13
li x14, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x14
csrrs x16, fflags, x0
fnmsub.d f16, f17, f16, f14, rtz
csrrs x18, fflags, x0
bclr x15, x14, x16
c.addw x15, x13
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x14, x20, x17
sh1add x18, x20, x15
c.lui x19, 0x7
fence r, r
fmaxm.s f20, f18, f13
csrrs x13, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
max x14, x18, x14
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x16, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f19, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x14, x20, x15
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x16, 56
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x19, 59
or x18, x13, x19
slti x15, x20, 1811
c.xor x13, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 6639220871251768502 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -167022332442440511 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f16, f13, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 12(x12)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x19, x13, 29
sh3add x16, x19, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x13, x13, (x8)
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x14, x20
fminm.d f18, f14, f19
csrrs x18, fflags, x0
subw x17, x19, x14
li x16, -1698868368085742740
csrrs x19, instret, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x14, x19, x14
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x14, x18, x17
addi x16, x15, -1271
c.add x20, x17
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x19, x14, 25
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x20, x20, (x9)
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 15(x8)
slli.uw x16, x15, 13
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x17, rne
csrrs x17, fflags, x0
binv x17, x20, x14
li x18, 0 # SDModel boundary_value: integer boundary operand
srli x17, x18, 50
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x13, 1(x9)
li x11, 2415919043
amomaxu.w.rl x17, x14, (x11)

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