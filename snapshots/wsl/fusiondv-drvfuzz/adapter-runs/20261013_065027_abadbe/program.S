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
li x13, 0x5a68ad5a68abf090
li x14, 0x48e23b86a52a11ec
li x15, 0x4ab67f978082be29
li x16, 0xda0f588e303e4de8
li x17, 0xd4317803df1d5d30
li x18, 0x72e3bafe9c7dd60b
li x19, 0xaeaabbda9a1a153f
li x20, 0x15254933f9bc4adb
li x8, 0xdaa60db1d9408c03
fmv.d.x f13, x8
li x8, 0xac9b9f2975fc2e89
fmv.d.x f14, x8
li x8, 0xf6cbc6f26f53b11f
fmv.d.x f15, x8
li x8, 0x475594c73ad2f5e7
fmv.d.x f16, x8
li x8, 0x22ad8a9637bf4eb5
fmv.d.x f17, x8
li x8, 0x45340567c24a140f
fmv.d.x f18, x8
li x8, 0x7252ad99ff126730
fmv.d.x f19, x8
li x8, 0xb06ea12a7dba5380
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb0cb9dd7f60a7e71
sd x10, 0(x9)
li x10, 0x7f768d6ee03d6ba8
sd x10, 8(x9)
li x10, 0x3e9e501a1320d246
sd x10, 16(x9)
li x10, 0x322a321f02c80d1b
sd x10, 24(x9)
li x10, 0x5349f0567ce89fce
sd x10, 32(x9)
li x10, 0x4d4e69d0c18d3a99
sd x10, 40(x9)
li x10, 0xfd8256b4de9fb341
sd x10, 48(x9)
li x10, 0xc4f812eddc48bc82
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f14, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
ori x20, x20, -1516
fence.i
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 7(x9)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x16, x19, -140
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f14, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f19, f20, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x15, x13, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4320195390089995352 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 8737184200915386153 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f14, f19, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x15, dyn
csrrs x16, fflags, x0
li x14, 5728332921680932350
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x16, dscratch0, x14
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x20, dyn
csrrs x17, fflags, x0
fli.s f13, 0x1.0p-16
csrrs x13, fflags, x0
fli.s f13, 0.875
csrrs x18, fflags, x0
li x11, 2415919059
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x17, x15, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f17, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.rl x19, x20, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x16, x17, x17
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 16(x10)
csrrs x20, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
addi x13, x20, 669
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
xori x15, x16, -168
c.ebreak
fli.d f16, 256.0
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x15
csrrs x19, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x15, x16, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f14, f17, f18, f15, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
mul x17, x13, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f19, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x14, x13, (x10)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x15, x14
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 8(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f19, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f16, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x15, rmm
csrrs x15, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x16, x13, x16
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x19, x15, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f19, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f13, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f17, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
bset x13, x20, x13
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x13, rtz
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f18, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x15, x15, 15
fminm.s f18, f15, f14
csrrs x18, fflags, x0
fltq.d x14, f15, f19
csrrs x16, fflags, x0
fmul.s f18, f18, f18, rdn
csrrs x20, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
clzw x18, x20
fminm.d f17, f20, f13
csrrs x20, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
binv x15, x16, x17
fence.i
csrrci x15, mscratch, 2
c.ebreak
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x16, x19, x18
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x15, x15, x18
li x17, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x17, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
bset x17, x13, x16
c.lui x13, 0xfffec
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltiu x16, x20, 102
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x14, x13, 1
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.rl x17, x19, (x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f19, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
bexti x20, x20, 57
li x14, 10
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x18, fflags, x14
li x12, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x19, 10(x12)
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f13, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x15
csrrs x14, fflags, x0
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f16, 4(x11)
csrrs x14, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x20, x17, 14
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
min x16, x13, x17
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x13
csrrs x17, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x15, rtz
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f16, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f14, f20, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x20, x14, (x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f13, f16, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f20, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f17, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919057
li x18, 1 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x18, x20, (x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f13, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bset x14, x14, x15
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x15, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.s f16, f19, f15
csrrs x19, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x13, 12
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f13, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x17, rup
csrrs x18, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f19, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x15, x13, 49
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x18, x13, 23
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
srai x15, x14, 3
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f20, f15, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sltiu x15, x18, -1220
li x10, 2415919057
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x15, x14, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f13, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x13, x20, -1690
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x14, x14, 41
li x16, 1 # SDModel boundary_value: integer boundary operand
ctz x13, x16
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sra x18, x20, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f17, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x15, x20, x18
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x19, x19, 256
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x15, x20, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x15, x18, 39
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x18, x13, (x12)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x13, 26
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x17, x20, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f19, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x17, x14, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f20, f17, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 0(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f14, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x14, 14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f18, f16, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x18, x13, (x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 4(sp)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x14, x13, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x15, x20
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x13, x17, x17
fli.s f15, min
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
add x20, x13, x19
csrrsi x15, dpc, 25
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x19
csrrs x18, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x15, x16, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f16, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x13, x18, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f15, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x20, x15
fence.i
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x10)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x19, x17, x15
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x16, x18, 1879
li x16, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x16
csrrs x15, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x16, x14, x19
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 7(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f20, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x18, 16(sp)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x14, x13, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f19, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
maxu x18, x19, x17
li x19, 1 # SDModel boundary_value: integer boundary operand
sext.b x20, x19
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 1(x12)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x20, x13, x17
fence.i
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x16
csrrs x18, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
andi x19, x15, 1443
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w x13, x18, (x8)
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 4(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f17, f13, f14, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
ctzw x16, x14
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x14, x15, (x9)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x17, x20, x20
fminm.d f15, f13, f18
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f17, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f18, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
andi x16, x16, -467
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f19, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f16, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
lui x13, 995328
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 5(x10)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x18, x15, x20
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x14, 54
fmaxm.s f18, f18, f19
csrrs x19, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x19, x20, x19
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
bset x14, x18, x19
li x14, 1 # SDModel boundary_value: integer boundary operand
srai x20, x14, 10
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.b x17, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f20, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919051
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x20, x19, (x10)
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x18, 3(x12)
fence irw, io
li x18, 0 # SDModel boundary_value: integer boundary operand
sltu x16, x18, x19
li x14, 0 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x13, x18, x19
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srl x19, x16, x16
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f14, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
minu x20, x14, x20
li x13, 1 # SDModel boundary_value: integer boundary operand
sh2add x17, x13, x18
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x16, x13, x20
fmsub.d f14, f19, f19, f17, dyn
csrrs x20, fflags, x0
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x20, x15
fltq.d x18, f19, f17
csrrs x15, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x15, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f17, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
li x14, 1 # SDModel boundary_value: integer boundary operand
slliw x19, x14, 1
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f13, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x13, x20, (x10)
csrrwi x14, dpc, 6
li x18, -1 # SDModel boundary_value: integer boundary operand
and x15, x18, x13
li x18, 1 # SDModel boundary_value: integer boundary operand
sra x14, x18, x20
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x13, -27
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f19, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x17, x15
fence.i
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x14, x16, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 10(x12)
csrrs x18, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w x16, x18, (x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1834040247 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 691419907 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f13, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x14, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f14, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.lui x15, 0xffff8
csrrci x14, mcause, 23
li x11, 2415919067
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x20, x13, (x11)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x18, x19, x14
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x16, x19, (x8)
li x13, -1 # SDModel boundary_value: integer boundary operand
mulhsu x18, x13, x15
li x18, 1 # SDModel boundary_value: integer boundary operand
sll x19, x18, x16
li x14, 1 # SDModel boundary_value: integer boundary operand
mulh x15, x14, x18
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 16(sp)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x18, x20, x16
fence i, ow
li x13, -1 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x13, x18, 1
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 13(x12)
fsgnjn.s f15, f20, f20
csrrs x19, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x13, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f15, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f16, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x16
csrrs x18, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x20, x13, x20
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x20
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x13, x15, x13
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x18, 0(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f19, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
div x20, x13, x14
li x19, 1 # SDModel boundary_value: integer boundary operand
binv x17, x19, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f18, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
max x13, x16, x14
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f19, 10(x12)
csrrs x19, fflags, x0
fminm.d f13, f17, f19
csrrs x14, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
sltiu x13, x18, -1733
li x17, -1 # SDModel boundary_value: integer boundary operand
sh3add x20, x17, x19
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.rl x13, x20, (x10)
li x19, 1 # SDModel boundary_value: integer boundary operand
c.mv x16, x19
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x15, x15, (x9)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x20, x14, x17
c.nop
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f17, f19, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x18
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x20, x13, x14
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x19, rmm
csrrs x16, fflags, x0
fmul.s f16, f20, f20, rmm
csrrs x18, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x15, x16, 39
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x18, x16
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
ori x14, x15, -848
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence r, irw
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -7656144247521792984 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f15, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fltq.d x17, f13, f19
csrrs x20, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x18, x14, 23
c.nop
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x13, x14, (x10)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x20
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
mulw x15, x14, x20
fadd.s f18, f16, f16, rmm
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
minu x17, x20, x19
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x17, rup
csrrs x15, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x16, x14, x20
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f18, 12(x12)
csrrs x16, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x18, x16, (x8)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x14, x19, 28
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f15, f14, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 1(x8)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mul x17, x13, x18
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x20, x16, (x9)
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 15(x8)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x19, x18, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x20, x18
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x17, x18, x17
fnmadd.s f13, f17, f20, f20, rtz
csrrs x20, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sub x17, x20, x15
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 0(sp)
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 8(x12)
csrrs x20, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x16, x16, (x9)
fltq.s x20, f16, f17
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
bexti x13, x14, 25
li x15, 0 # SDModel boundary_value: integer boundary operand
ctzw x19, x15
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x18, rup
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
srli x16, x13, 21
li x20, 0 # SDModel boundary_value: integer boundary operand
c.mv x19, x20
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 16(x10)
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f16, 13(x8)
csrrs x14, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x13, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f15, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fli.d f16, 0.375
csrrs x17, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x17, x15, 21
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
fle.s x16, f19, f19
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f14, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919063
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x18, x15, (x11)
lui x16, 786432
li x19, -1 # SDModel boundary_value: integer boundary operand
srli x18, x19, 0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x13, 5
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 4(x9)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x19, x20
c.ebreak
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x18, x14, x16
fli.s f16, 0.75
csrrs x18, fflags, x0
lui x15, 204800
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x20, x16, 5
lui x20, 962560
li x8, 2415919068
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x18, x13, (x8)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x19, x19, (x10)
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 9(x11)
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
bset x14, x13, x14
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x13, 13(x9)
fence.i
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 3(x11)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x17, x17, x17
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x16, x18, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fli.s f20, 0x1.0p-15
csrrs x13, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x14, rne
csrrs x16, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x14, x19
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 0(x8)
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x15, 7(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x14, x17, (x11)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x20, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f16, f14, f20, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 0(x9)
li x16, -1 # SDModel boundary_value: integer boundary operand
bclri x13, x16, 23
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f13, 7(x12)
csrrs x17, fflags, x0
fence.i
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x16, x13
li x15, -1 # SDModel boundary_value: integer boundary operand
c.srli x15, 39
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x20, x16, 22
li x16, -1 # SDModel boundary_value: integer boundary operand
cpop x14, x16
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x20, x19, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f17, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 4(x8)
li x13, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x13, x15
fli.s f15, 32768.0
csrrs x17, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x13, x15, x19
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x15, 16(x11)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x14, rmm
csrrs x14, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x15, dyn
csrrs x13, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x17, x18, x20
fminm.s f16, f18, f19
csrrs x13, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x14, x16, (x10)
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x18, 14(x10)
fleq.s x15, f13, f19
csrrs x14, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f15, x17
csrrs x15, fflags, x0
li x15, -2511260934434438808
li x15, -1 # SDModel boundary_value: integer boundary operand
csrrc x19, cycle, x15
fleq.d x19, f18, f20
csrrs x14, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d x14, x20, (x9)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f16, f16, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
srlw x15, x19, x17
li x18, 1 # SDModel boundary_value: integer boundary operand
clzw x14, x18
li x10, 2415919045
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x16, x15, (x10)
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x16, 12(sp)
fence.i
li x19, 0 # SDModel boundary_value: integer boundary operand
mulhsu x15, x19, x19
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x14, dyn
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f18, f14, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
sll x16, x14, x20
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f18, f20, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f18, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
fence rw, o
li x17, -1 # SDModel boundary_value: integer boundary operand
slliw x15, x17, 9
li x19, 1 # SDModel boundary_value: integer boundary operand
srai x19, x19, 63
flt.s x16, f15, f15
csrrs x13, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
srl x16, x19, x14
li x16, -1 # SDModel boundary_value: integer boundary operand
c.mv x16, x16
fmsub.d f18, f19, f19, f19, dyn
csrrs x15, fflags, x0
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 12(x9)
fleq.d x15, f14, f17
csrrs x13, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x16, x13
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x19, 1
li x12, 2415919048
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x17, x15, (x12)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclri x14, x19, 26
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x15, x19, 34
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f18, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
c.li x20, 22
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x15, x15, (x11)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
li x11, 2415919066
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x16, x16, (x11)
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 12(sp)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x14, x14, x14
li x11, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f16, 11(x11)
csrrs x18, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 16(x12)
li x12, 2415919037
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x20, x18, (x12)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x16, x15, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f19, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 4(x9)
li x8, 2415919039
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x17, x18, (x8)
li x16, -1 # SDModel boundary_value: integer boundary operand
min x19, x16, x18
li x17, 1 # SDModel boundary_value: integer boundary operand
zext.h x15, x17
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x17, x15, x15
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 0(x10)
li x19, -1 # SDModel boundary_value: integer boundary operand
sra x13, x19, x14
li x18, 0 # SDModel boundary_value: integer boundary operand
min x13, x18, x15
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x13
csrrs x16, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x20, x20, x13
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x17, 1(x12)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binvi x16, x18, 8
li x18, 20
li x18, -1 # SDModel boundary_value: integer boundary operand
csrrs x18, fflags, x18
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x13, x13, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f16, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f17, f18, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x15, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f19, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
slli x20, x19, 55
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x20, 16(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x15, x14, (x12)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.rl x16, x13, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f17, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
sra x15, x13, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x14, 23
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x16, dyn
csrrs x17, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srli x15, 49
fadd.d f19, f14, f14, dyn
csrrs x18, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x13, x19, x13
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x18, x17, x20
li x9, 2415919047
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x17, x13, (x9)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x17, dyn
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f20, f15, f16, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x20, x15, (x8)
csrrsi x17, frm, 2
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2170082822966161599 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -1379418851192279921 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f19, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919052
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x19, x16, (x12)
li x18, -1 # SDModel boundary_value: integer boundary operand
clz x19, x18
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x20, x16, x16
fence.tso
fence io, iorw
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f13, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x18, 14(x12)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x18, x17, x20
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x14
csrrs x15, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x17, x15
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add x18, x13, x15
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x13, 16(sp)
fmin.s f14, f20, f20
csrrs x20, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
sh3add x18, x20, x14
li x15, 1 # SDModel boundary_value: integer boundary operand
sltu x20, x15, x14
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x13, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f14, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x19
csrrs x14, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x14, x16, x19
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x15, 10(x10)
li x13, 1 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x14, 8(x12)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x20, x20, x14
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x13, x16
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
max x16, x16, x20
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 15(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f15, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
mul x18, x15, x14
fleq.s x13, f19, f18
csrrs x15, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x20, x18, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f15, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
and x18, x16, x18
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x15, x20, 1163
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f17, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 16(x9)
fminm.d f18, f19, f20
csrrs x19, fflags, x0
li x12, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 13(x12)
csrrs x14, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srli x14, 9
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x17, dyn
csrrs x19, fflags, x0
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 4(x11)
fltq.d x16, f16, f19
csrrs x17, fflags, x0
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x16, 4(x9)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slli x13, x14, 7
c.lui x13, 0x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f20, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
clzw x16, x14
li x13, -1 # SDModel boundary_value: integer boundary operand
bclr x15, x13, x17
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srai x14, 62
fnmadd.d f20, f20, f18, f18, rup
csrrs x14, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x16, x20, x18
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x18, 0(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f18, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
lui x14, 1036288
li x15, 0 # SDModel boundary_value: integer boundary operand
mulhsu x16, x15, x13
fence.i
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 9(x12)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x15, x18, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
sext.h x19, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f17, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x16, x19
li x10, 2415919057
li x16, -1 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x16, x13, (x10)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x15, x15
li x12, 2415919063
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x13, x14, (x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f20, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f14, f13, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f18, f20, f14, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fnmadd.d f18, f20, f13, f13, dyn
csrrs x17, fflags, x0
li x11, 2415919035
li x15, 0 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x15, x20, (x11)
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x18, 5(x9)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x17, x18, x18
fence.i
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x14, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f16, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x17, -3
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x15, 5(x12)
li x16, 1 # SDModel boundary_value: integer boundary operand
binv x20, x16, x14
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 16(x12)
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x19, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f17, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fltq.d x19, f14, f13
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x20, x18, x15
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.aq x20, x19, (x10)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x20, x20, x15
c.nop
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srli x13, 43
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.rl x18, x18, (x8)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f18, f17, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x20, x17, 44
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f20, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 8(sp)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
slt x13, x17, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x18, x19, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f17, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x16, 12(sp)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x14, 13
li x18, -1 # SDModel boundary_value: integer boundary operand
subw x15, x18, x17
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 5(x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f15, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
mulhsu x20, x18, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x19, x16, 1657
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srli x20, x16, 38
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f20, f20, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x15, rne
csrrs x13, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x16, x18, 1402
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x13, x13
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x14, x17
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x16, x13, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f17, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x18, x15, 15
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
fli.d f14, 1.75
csrrs x19, fflags, x0
fnmsub.s f17, f14, f15, f15, rup
csrrs x14, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 8(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f18, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x13, -27
li x20, 0 # SDModel boundary_value: integer boundary operand
max x13, x20, x15
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
fadd.s f13, f17, f17, rtz
csrrs x15, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sub x14, x19, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f13, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f17, x13, dyn
csrrs x16, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
ctzw x19, x15
li x16, -6077563990491435456
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
csrrc x16, dscratch1, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x16, x14
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x13, x13
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919038
li x19, 1 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x19, x20, (x8)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x13, x18
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x16, 8(sp)
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fence.i
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 16(x11)
fltq.s x14, f13, f15
csrrs x13, fflags, x0
fli.s f15, 1.0
csrrs x16, fflags, x0
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x19, -10
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f17, f15, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
subw x17, x20, x19
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 9(x9)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x16, x14, (x9)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x16, x14, x16
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x18, x18, x14
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x17, x16, x13
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 0(x9)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.rl x18, x16, (x9)
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 11(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f18, f20, f18, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 1141020804
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x15, dcsr, x15
fmin.s f16, f18, f18
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x16, x19, x18
li x17, 1 # SDModel boundary_value: integer boundary operand
c.addiw x17, 6
li x18, 1 # SDModel boundary_value: integer boundary operand
c.add x20, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f17, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x16, x19
fltq.d x13, f18, f16
csrrs x14, fflags, x0
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 11(x10)
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f16, f17, f15, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f19, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f14, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f14, 4(x9)
csrrs x15, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x16, x14, 19
li x13, -1 # SDModel boundary_value: integer boundary operand
c.add x20, x13
fnmsub.d f18, f17, f15, f15, rup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f15, f18, f20, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x15, 12(x12)
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x20
csrrs x19, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x14, x17, 1465
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f20, f17, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x19, x18, (x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1066486741 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2447900308 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f14, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f15, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x19, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f13, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x13, x18, x15
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x19, rdn
csrrs x18, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x19, x15, (x9)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x19
csrrs x16, fflags, x0
li x12, 2415919040
li x15, 1 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x15, x14, (x12)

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