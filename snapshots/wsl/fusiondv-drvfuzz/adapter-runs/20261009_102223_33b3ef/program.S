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
li x13, 0x2124fecd197ecd42
li x14, 0x25a911ff558508fc
li x15, 0x4a02af3a02c6fc54
li x16, 0x79961b141858b3fb
li x17, 0x1b454ef631aae881
li x18, 0x2d583e3e36be2e3a
li x19, 0x1f085b55b233be39
li x20, 0x35d5abefddd4a4ed
li x8, 0x4f9b7ee496587c79
fmv.d.x f13, x8
li x8, 0xd390bbf1c8686ee
fmv.d.x f14, x8
li x8, 0x275a1037d8770c21
fmv.d.x f15, x8
li x8, 0x550501bd2565c916
fmv.d.x f16, x8
li x8, 0x8f26ffb941a84a27
fmv.d.x f17, x8
li x8, 0x35931eb636ee5f8a
fmv.d.x f18, x8
li x8, 0x771dceea1ed0c199
fmv.d.x f19, x8
li x8, 0x20d4ad846b8f0e0b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7cdc5f569577ec84
sd x10, 0(x9)
li x10, 0xd4a36e80c746072e
sd x10, 8(x9)
li x10, 0xdcea087f89b2ef09
sd x10, 16(x9)
li x10, 0xfe16c2149d86bff4
sd x10, 24(x9)
li x10, 0x92a4ac563ade094c
sd x10, 32(x9)
li x10, 0xd0787e240129b4e7
sd x10, 40(x9)
li x10, 0xccdfda6ff4cd3dad
sd x10, 48(x9)
li x10, 0xfb1fa25760311e5d
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x20, x16, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f19, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.sub x15, x13
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x18, x15
li x8, 2415919065
lhu x18, 13(x8)
sraiw x19, x13, 23
addiw x17, x17, -2045
fcvt.d.lu f14, x15, rmm
csrrs x18, fflags, x0
c.addiw x19, -23
li x11, 2415919064
amominu.w.aqrl x20, x20, (x11)
sh3add x20, x15, x19
fcvt.s.wu f20, x20, dyn
csrrs x13, fflags, x0
sltiu x14, x19, -335
li x20, -1 # SDModel boundary_value: integer boundary operand
mul x18, x20, x13
div x20, x17, x18
fminm.d f13, f18, f15
csrrs x13, fflags, x0
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x20, x17
fltq.s x20, f17, f14
csrrs x16, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
orc.b x16, x14
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x15, 4(x10)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x14, 57
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f15, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
bext x16, x16, x17
bext x13, x19, x19
fle.s x13, f20, f18
csrrs x17, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.or x14, x15
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x18, x17, 3
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x13, x16, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f17, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f19, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
sll x14, x15, x17
li x10, 2415919039
lhu x16, 4(x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f19, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x15, x13
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x13, -17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
flt.d x19, f17, f20
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fdiv.d f13, f20, f16, dyn
csrrs x17, fflags, x0
li x8, 2415919055
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x17, x20, (x8)
fcvt.d.lu f14, x19, rtz
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x18, x13, x20
fcvt.lu.s x13, f19, rtz
csrrs x20, fflags, x0
mulh x16, x20, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f19, f20, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919053
sb x13, 6(x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f20, f13, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
clz x18, x17
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x20, x16, x19
flt.d x18, f17, f20
csrrs x15, fflags, x0
li x9, 2415919059
fsd f15, 9(x9)
csrrs x20, fflags, x0
li x2, 2415919067
c.lwsp x20, 16(sp)
li x10, 2415919066
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x18, x15, (x10)
li x10, 2415919070
c.ld x15, 0(x10)
c.lui x16, 0x4
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
remw x19, x17, x13
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 15(x9)
csrrs x20, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x10, 2415919060
amoor.d.aq x18, x15, (x10)
c.addiw x20, -16
fmax.s f14, f18, f19
csrrs x13, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 0(x10)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x14, x15, -799
li x8, 2415919060
lhu x20, 12(x8)
slli x13, x18, 16
fmv.x.w x13, f16
csrrs x15, fflags, x0
fli.d f15, 0x1.0p-15
csrrs x18, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x19, rne
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f20, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x14, x14, x18
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x13, x18
srliw x15, x13, 2
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x20, x13, (x8)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x14, x19, 23
li x12, 2415919059
fld f19, 2(x12)
csrrs x13, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x17
csrrs x19, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x13, rup
csrrs x14, fflags, x0
mulhu x20, x16, x19
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x20, x18, (x10)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x10)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x19, x17, 51
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x17
csrrs x15, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
max x14, x17, x19
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x20, x13, (x10)
sh2add x18, x13, x14
li x2, 2415919039
c.lwsp x14, 16(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f20, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.li x18, -5
lui x18, 331776
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x13, 3(x12)
fcvt.l.d x16, f13, rtz
csrrs x20, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x20, x14, x17
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x15, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f13, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrsi x15, time, 19
divu x15, x16, x16
li x2, 2415919037
c.swsp x17, 8(sp)
bclr x18, x17, x20
binv x15, x14, x18
fence.i
li x11, 2415919044
lh x13, 3(x11)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x17, 16(sp)
li x8, 2415919047
flw f18, 2(x8)
csrrs x20, fflags, x0
c.ebreak
fcvt.w.d x19, f17, dyn
csrrs x14, fflags, x0
li x8, 2415919037
amoxor.d.aq x18, x18, (x8)
li x19, 1 # SDModel boundary_value: integer boundary operand
binvi x19, x19, 37
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f15, 7(x11)
csrrs x18, fflags, x0
feq.d x17, f18, f15
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.wu.d x16, f16, dyn
csrrs x16, fflags, x0
li x9, 2415919042
amoxor.d.aq x13, x17, (x9)
fnmsub.s f18, f13, f13, f17, dyn
csrrs x18, fflags, x0
fleq.s x20, f19, f18
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f18, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsqrt.d f20, f13, rne
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f15, f13, f16, f15, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.tso
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f17, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
add.uw x15, x17, x19
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f17, 10(x12)
csrrs x19, fflags, x0
fcvt.lu.s x20, f15, dyn
csrrs x16, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
minu x19, x14, x15
li x11, 2415919057
flw f16, 6(x11)
csrrs x17, fflags, x0
fltq.s x17, f15, f13
csrrs x17, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x15, x15
srl x16, x19, x19
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x17, x14, x19
li x13, 1 # SDModel boundary_value: integer boundary operand
slli.uw x18, x13, 62
fcvt.lu.s x18, f18, dyn
csrrs x17, fflags, x0
orc.b x19, x15
li x12, 2415919040
c.sd x13, 8(x12)
li x11, 2415919038
amoxor.d.rl x14, x17, (x11)
fnmsub.s f19, f17, f13, f15, dyn
csrrs x20, fflags, x0
fcvtmod.w.d x20, f15, rtz
csrrs x17, fflags, x0
li x10, 2415919067
fld f14, 8(x10)
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fmsub.d f14, f13, f18, f14, dyn
csrrs x19, fflags, x0
fli.s f13, 0.3125
csrrs x13, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x20, x19, x17
li x11, 2415919049
lh x20, 10(x11)
fltq.s x16, f14, f15
csrrs x18, fflags, x0
fcvt.s.d f14, f15, rdn
csrrs x18, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x16, rup
csrrs x18, fflags, x0
feq.s x15, f18, f19
csrrs x19, fflags, x0
divu x14, x13, x18
li x10, 2415919057
fsd f14, 14(x10)
csrrs x17, fflags, x0
fli.d f19, 1.0
csrrs x20, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binv x15, x15, x16
feq.d x14, f18, f18
csrrs x17, fflags, x0
slliw x19, x15, 14
min x13, x14, x15
li x18, -3976398034405585071
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x15, instret, x18
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x17, x17, x20
fmaxm.d f16, f20, f18
csrrs x14, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x15, x14, x16
li x11, 2415919037
amoxor.d x14, x18, (x11)
fmaxm.d f16, f20, f14
csrrs x14, fflags, x0
csrrci x14, mscratch, 12
fsgnjx.d f13, f19, f15
csrrs x16, fflags, x0
and x19, x20, x19
binv x13, x18, x17
li x14, 1 # SDModel boundary_value: integer boundary operand
addiw x16, x14, -1441
li x2, 2415919064
c.lwsp x14, 0(sp)
fcvt.d.wu f19, x13
csrrs x19, fflags, x0
fmin.d f17, f14, f15
csrrs x18, fflags, x0
fence.i
li x12, 2415919058
c.ld x14, 16(x12)
c.add x14, x18
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x18, 12(sp)
min x16, x19, x15
li x10, 2415919051
c.lw x14, 12(x10)
li x11, 2415919049
amomax.w.aqrl x15, x14, (x11)
addiw x17, x15, -730
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f17, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fnmsub.d f16, f14, f14, f15, rmm
csrrs x17, fflags, x0
fsub.s f18, f18, f18, rdn
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.s.l f15, x19, rtz
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f19, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919049
sd x14, 5(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f14, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f17, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919046
amoswap.d.aq x15, x14, (x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2672619853 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 575691953 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f18, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fcvt.d.lu f18, x19, rdn
csrrs x15, fflags, x0
li x11, 2415919054
flw f16, 6(x11)
csrrs x16, fflags, x0
sra x20, x13, x16
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x17, x19, 15
sh3add x14, x16, x13
sh3add.uw x17, x19, x16
li x20, 2
csrrc x17, frm, x20
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x14, x18, x13
minu x16, x20, x16
li x20, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x20
csrrs x13, fflags, x0
fli.d f19, 0.375
csrrs x13, fflags, x0
bset x14, x16, x15
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x19, rmm
csrrs x13, fflags, x0
li x9, 2415919045
amoand.d.aqrl x15, x17, (x9)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x18, x14, (x9)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
srl x19, x19, x18
fnmadd.s f17, f17, f17, f19, rne
csrrs x15, fflags, x0
li x11, 2415919048
amomin.w.aq x18, x20, (x11)
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f15, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.add x17, x13
fmin.s f16, f20, f20
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f19, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f16, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x18, x19
c.or x13, x14
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x18, x14, x18
sll x18, x20, x16
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f14, f13, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x17, x13, x16
sltiu x19, x14, -546
li x12, 2415919038
c.ld x14, 8(x12)
fcvt.wu.s x18, f17, rne
csrrs x15, fflags, x0
lui x20, 585728
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x19, x19, (x9)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x19, x18
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x18, x19, x15
fdiv.s f14, f13, f16, rtz
csrrs x17, fflags, x0
fleq.d x16, f14, f13
csrrs x16, fflags, x0
addi x13, x20, -702
c.addiw x13, -14
froundnx.d f16, f16, rtz
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f19, f13, f18, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
bseti x17, x14, 25
li x10, 2415919053
c.sd x13, 8(x10)
fsgnj.s f18, f18, f19
csrrs x20, fflags, x0
fsgnjx.d f19, f20, f15
csrrs x14, fflags, x0
fence.i
fcvt.d.lu f16, x15, dyn
csrrs x18, fflags, x0
cpop x17, x14
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x15, rtz
csrrs x16, fflags, x0
fcvt.l.d x19, f18, dyn
csrrs x15, fflags, x0
fence iw, or
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x13, x18, x19
li x9, 2415919064
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x18, x15, (x9)
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f20, 1(x8)
csrrs x15, fflags, x0
remw x19, x18, x20
c.ebreak
minu x13, x17, x20
sltiu x18, x13, 1371
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x19, -13
li x10, 2415919064
amomin.w.aqrl x20, x15, (x10)
fmin.d f20, f17, f19
csrrs x20, fflags, x0
fltq.d x14, f14, f15
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f18, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919064
li x17, 1 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x17, x13, (x10)
fence.i
fleq.s x15, f17, f18
csrrs x16, fflags, x0
li x2, 2415919041
c.sdsp x14, 0(sp)
zext.h x19, x16
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x16, x14, x19
li x11, 2415919045
c.sw x15, 12(x11)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
maxu x20, x17, x18
c.or x14, x13
add x19, x14, x19
sltiu x18, x19, 228
fcvt.d.wu f13, x20
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f17, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f20, f17, f20, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x20, x18
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
lui x15, 290816
min x15, x13, x14
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x13, x19, x15
li x2, 2415919058
c.sdsp x16, 0(sp)
addw x17, x18, x18
li x12, 2415919062
amoor.w.aq x19, x17, (x12)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
bset x17, x15, x13
li x17, 0 # SDModel boundary_value: integer boundary operand
sltu x15, x17, x16
li x10, 2415919068
c.sd x15, 16(x10)
div x17, x13, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f19, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x17, x20, x19
c.sub x13, x15
mul x15, x19, x17
andi x13, x19, 406
fence.tso
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
and x14, x20, x15
divuw x14, x20, x18
li x9, 2415919062
amominu.w x20, x20, (x9)
li x11, 2415919062
fsw f15, 4(x11)
csrrs x15, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x17, x16, x20
fcvt.wu.s x18, f17, rmm
csrrs x14, fflags, x0
li x10, 2415919066
amomaxu.d.aqrl x15, x16, (x10)
bset x20, x13, x17
li x13, 1 # SDModel boundary_value: integer boundary operand
c.slli x13, 34
c.or x13, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f19, f18, f19, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919070
sw x14, 13(x11)
slli.uw x18, x18, 57
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d x19, x19, (x12)
li x15, 1 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
fsub.s f15, f15, f15, rup
csrrs x18, fflags, x0
fadd.d f20, f18, f19, rdn
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -7636106941909228499 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1892122413154503040 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f17, f13, f16, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x15, 1(x11)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x16, 0(x12)
rem x17, x14, x14
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sra x18, x17, x19
add.uw x19, x19, x14
fleq.s x18, f16, f14
csrrs x19, fflags, x0
c.mv x15, x15
remw x20, x19, x18
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x9, 2415919033
amoand.w.aqrl x13, x17, (x9)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x18, x18
sllw x20, x17, x16
fcvt.d.w f16, x18
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f15, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919068
amominu.d.aq x14, x19, (x12)
srai x19, x15, 28
addw x17, x18, x20
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x18
csrrs x14, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x17, 57
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x20, x14, 3
srli x13, x16, 17
mulw x16, x19, x20
li x10, 2415919065
lw x17, 13(x10)
li x10, 2415919048
lh x15, 7(x10)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 0(x8)
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 2(x9)
cpopw x13, x18
li x2, 2415919049
c.sdsp x15, 16(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f13, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919048
amominu.w.aqrl x16, x17, (x11)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x19, x16
clzw x17, x13
fmv.d.x f13, x15
csrrs x19, fflags, x0
bseti x14, x20, 61
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x9)
li x2, 2415919047
c.lwsp x17, 8(sp)
c.lui x17, 0x4
slliw x15, x13, 1
fcvt.d.wu f15, x18
csrrs x17, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x18, rtz
csrrs x20, fflags, x0
divuw x18, x17, x14
add.uw x15, x16, x13
li x16, 0 # SDModel boundary_value: integer boundary operand
c.mv x19, x16
andi x17, x13, 326
mulhsu x20, x19, x14
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x17, x19, (x10)
mul x18, x16, x13
srli x19, x18, 43
maxu x16, x14, x18
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x14, 1
li x13, -1 # SDModel boundary_value: integer boundary operand
min x16, x13, x16
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x13, x13, 2
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x13, x17
li x12, 2415919072
fsd f16, 2(x12)
csrrs x15, fflags, x0
fsgnjn.d f13, f19, f17
csrrs x15, fflags, x0
fli.d f16, 0.4375
csrrs x18, fflags, x0
sh2add x18, x17, x20
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x13, x17, x19
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 8(x9)
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
or x15, x13, x15
li x12, 2415919049
sw x18, 1(x12)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srli x14, 39
li x12, 2415919061
amoxor.d.rl x19, x18, (x12)
fmv.w.x f16, x20
csrrs x20, fflags, x0
fsgnj.s f15, f14, f14
csrrs x20, fflags, x0
sh1add x13, x19, x16
fsgnjn.s f17, f14, f19
csrrs x15, fflags, x0
divuw x19, x16, x15
fence.i
fcvt.w.d x14, f13, rmm
csrrs x14, fflags, x0
li x12, 2415919059
amomax.d.rl x18, x19, (x12)
li x14, -1 # SDModel boundary_value: integer boundary operand
maxu x17, x14, x17
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
sub x19, x14, x14
remw x18, x17, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x20, 16(sp)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f13, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 2(x8)
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f13, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x16, x18, x20
add x15, x14, x16
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x19, x18, x20
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x13, x20
subw x16, x13, x15
li x17, -1 # SDModel boundary_value: integer boundary operand
c.addi x17, -32
slt x18, x16, x17
fltq.d x18, f14, f17
csrrs x13, fflags, x0
li x12, 2415919071
amoand.d.rl x17, x20, (x12)
fcvt.d.w f18, x20
csrrs x13, fflags, x0
fmaxm.d f19, f16, f13
csrrs x13, fflags, x0
fle.d x15, f17, f14
csrrs x20, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x13, x13
c.srli x13, 41
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
ori x17, x18, 447
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
max x13, x13, x17
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x17, x19, 21
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x19, x17, (x8)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.h x14, x19
fsub.s f19, f13, f17, rdn
csrrs x19, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x18, x18, 38
srai x16, x13, 53
sh1add x15, x16, x17
fence.i
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x19
csrrs x16, fflags, x0
c.lui x15, 0x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
srli x18, x15, 46
fence.i
li x8, 2415919052
lbu x15, 0(x8)
fminm.s f14, f17, f18
csrrs x18, fflags, x0
remw x13, x14, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f20, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x19, x14, (x12)
li x9, 2415919066
c.lw x13, 0(x9)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x15, x16, 24
fle.d x20, f19, f18
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x16, x13
bseti x20, x15, 42
fli.d f19, 32768.0
csrrs x15, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x18, x17
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x18, x14
li x9, 2415919065
flw f15, 3(x9)
csrrs x15, fflags, x0
froundnx.s f20, f19, rmm
csrrs x18, fflags, x0
li x8, 2415919042
amoand.d.rl x14, x13, (x8)
fmaxm.d f15, f15, f20
csrrs x18, fflags, x0
li x9, 2415919051
amoor.w.aqrl x20, x14, (x9)
li x17, -1 # SDModel boundary_value: integer boundary operand
addiw x20, x17, 17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f17, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919053
flw f16, 16(x9)
csrrs x18, fflags, x0
froundnx.s f19, f15, rtz
csrrs x16, fflags, x0
mul x19, x16, x16
zext.h x19, x14
li x15, -1 # SDModel boundary_value: integer boundary operand
c.addi x15, 13
li x12, 2415919037
li x18, -1 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x18, x13, (x12)
c.and x14, x13
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpop x16, x15
sltu x18, x13, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f15, f16, f19, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bseti x17, x17, 60
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x19, x17, (x8)
flt.d x13, f15, f14
csrrs x14, fflags, x0
froundnx.s f16, f19, rdn
csrrs x18, fflags, x0
li x9, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 14(x9)
fcvt.s.wu f17, x19, dyn
csrrs x18, fflags, x0
andi x17, x14, 1024
li x10, 2415919052
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x19, x15, (x10)
fmv.d.x f17, x13
csrrs x13, fflags, x0
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 4(x12)
li x15, 1 # SDModel boundary_value: integer boundary operand
min x19, x15, x15
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x17, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f16, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmul.s f17, f18, f13, rne
csrrs x17, fflags, x0
sh2add.uw x15, x13, x13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sext.b x19, x13
li x2, 2415919041
c.lwsp x20, 4(sp)
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x19
csrrs x17, fflags, x0
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x14, x13
fclass.s x18, f13
csrrs x13, fflags, x0
li x9, 2415919035
amoxor.w.aq x18, x18, (x9)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x17, rdn
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 3554485599 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1166582025 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f15, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x20, x19, x13
c.sub x14, x13
li x20, 0 # SDModel boundary_value: integer boundary operand
bseti x19, x20, 44
fence.i
sltu x20, x14, x13
or x16, x13, x14
fcvtmod.w.d x15, f14, rtz
csrrs x14, fflags, x0
c.lui x15, 0xf
sext.b x18, x17
fmax.s f14, f15, f14
csrrs x18, fflags, x0
addw x19, x16, x14
li x15, 0 # SDModel boundary_value: integer boundary operand
bclri x19, x15, 19
fle.s x19, f13, f13
csrrs x15, fflags, x0
li x12, 2415919057
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x16, x20, (x12)
li x8, 2415919055
amomin.d.aqrl x17, x16, (x8)
fsgnjx.s f13, f19, f20
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f17, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
zext.h x20, x20
addi x15, x16, -143
li x13, -1 # SDModel boundary_value: integer boundary operand
bset x18, x13, x20
fence.i
li x13, 1 # SDModel boundary_value: integer boundary operand
addiw x15, x13, -118
fence.i
li x11, 2415919051
amoand.d.aqrl x14, x13, (x11)
li x12, 2415919068
li x17, -1 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x17, x17, (x12)
fence orw, iorw
li x10, 2415919067
lb x19, 4(x10)
c.srai x15, 29
froundnx.d f14, f18, rtz
csrrs x16, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x16, x18, (x8)
bclri x15, x19, 48
fclass.s x14, f16
csrrs x16, fflags, x0
remu x16, x19, x17
li x8, 2415919069
lwu x13, 13(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f18, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fle.d x16, f14, f14
csrrs x18, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x19, x19, (x10)
srlw x19, x20, x19
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x18, x13, x17
li x9, 2415919039
amoand.d x13, x19, (x9)
c.lui x15, 0xa
fence.i
flt.s x17, f15, f15
csrrs x13, fflags, x0
binv x18, x18, x19
addiw x13, x14, 1390
li x12, 2415919036
fld f20, 6(x12)
csrrs x17, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x18, x19
fence.i
li x9, 2415919050
sh x19, 8(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x19, x19, (x10)
fence.i
fle.d x18, f20, f16
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919053
flw f15, 1(x11)
csrrs x15, fflags, x0
li x10, 2415919038
amomin.d.aqrl x18, x18, (x10)
srl x16, x16, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f19, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f15, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.nop
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 0(sp)
fsqrt.d f16, f15, rmm
csrrs x18, fflags, x0
li x10, 2415919040
amoand.d x18, x17, (x10)
fmsub.d f13, f13, f18, f16, dyn
csrrs x16, fflags, x0
li x10, 2415919067
lbu x18, 9(x10)
andi x18, x20, 1851
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f20, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.xor x13, x13
feq.s x14, f16, f14
csrrs x16, fflags, x0
fmax.s f14, f19, f18
csrrs x13, fflags, x0
fleq.s x17, f13, f19
csrrs x19, fflags, x0
srli x14, x19, 63
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x17, 8(x8)
addi x15, x14, -1053
sext.h x14, x20
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
bext x18, x18, x13
fcvt.s.lu f14, x15, dyn
csrrs x20, fflags, x0
fence.tso
froundnx.s f20, f13, rdn
csrrs x16, fflags, x0
csrrwi x16, mscratch, 25
li x2, 2415919063
c.ldsp x18, 8(sp)
fcvt.s.d f16, f13, dyn
csrrs x19, fflags, x0
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f20, 4(x9)
csrrs x18, fflags, x0
froundnx.s f16, f18, dyn
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 8(sp)
fcvt.d.lu f19, x17, rup
csrrs x13, fflags, x0
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 15(x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f18, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
srl x19, x17, x14
fcvt.l.s x18, f14, rdn
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f20, f17, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.s x14, f16, f19
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f15, f19, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
bext x16, x13, x13
csrrwi x13, dscratch1, 9
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 12(x9)
fence.i
li x10, 2415919051
amoand.d.aqrl x14, x15, (x10)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x16, x17, 32
fence.i
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x14, x17
fence.i
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x15, 0(x11)
srlw x15, x19, x18
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 2(x9)
divw x15, x19, x18
li x8, 2415919032
c.ld x13, 8(x8)
li x9, 2415919066
lwu x14, 6(x9)
fltq.s x14, f13, f20
csrrs x17, fflags, x0
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x13, x15
fmin.d f20, f18, f20
csrrs x14, fflags, x0
fleq.d x13, f14, f18
csrrs x16, fflags, x0
c.ebreak
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f16, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 10(x11)
fcvt.s.lu f13, x15, dyn
csrrs x19, fflags, x0
fclass.s x19, f14
csrrs x18, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x20, x16, 2
fminm.d f15, f15, f15
csrrs x14, fflags, x0
fcvt.w.d x20, f20, dyn
csrrs x15, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x17, rdn
csrrs x16, fflags, x0
fsgnjx.d f20, f16, f14
csrrs x15, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x17, x19, x17
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x16, x19, x19
li x9, 2415919041
c.sw x15, 0(x9)
fdiv.d f13, f19, f13, dyn
csrrs x15, fflags, x0
fltq.d x16, f15, f13
csrrs x19, fflags, x0
divw x19, x16, x13
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 4(x10)
mulh x17, x16, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919069
amoor.w.aqrl x15, x18, (x12)
li x16, -1 # SDModel boundary_value: integer boundary operand
cpopw x13, x16
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.rl x17, x20, (x8)
li x11, 2415919050
amomax.d.rl x17, x13, (x11)
csrrwi x20, dscratch1, 8
lui x16, 835584
sub x16, x20, x19
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x13, rdn
csrrs x19, fflags, x0
c.and x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fround.d f14, f17, rmm
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x16, x14, 13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f14, f15, f14, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x14, x15
fleq.d x19, f13, f13
csrrs x14, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
bext x16, x20, x17
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f15, 7(x10)
csrrs x13, fflags, x0
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 2(x10)
li x16, 1 # SDModel boundary_value: integer boundary operand
slli.uw x16, x16, 37
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x15, x14, x20
srliw x13, x18, 30
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f15, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
slli.uw x18, x16, 44
li x11, 2415919044
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x13, x19, (x11)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulh x20, x14, x17
c.addi16sp sp, 16
fmaxm.d f16, f19, f20
csrrs x15, fflags, x0
li x10, 2415919065
fsd f20, 1(x10)
csrrs x13, fflags, x0
zext.h x16, x19
li x12, 2415919067
c.sw x13, 0(x12)
li x17, -1 # SDModel boundary_value: integer boundary operand
addi x13, x17, 157
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
srai x16, x20, 33
fcvt.wu.s x19, f13, rtz
csrrs x16, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sub x15, x18, x14
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 0(x8)
fcvt.l.s x16, f19, rtz
csrrs x20, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
max x17, x13, x13
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x18, x16
fcvt.wu.s x19, f16, dyn
csrrs x15, fflags, x0
li x18, 8104049269884653099
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrs x14, dscratch1, x18
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x16, 8154931859479761472
csrrc x14, dpc, x16
fsgnjn.d f16, f17, f20
csrrs x20, fflags, x0
fminm.s f18, f18, f20
csrrs x18, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x16, x14, -1344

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