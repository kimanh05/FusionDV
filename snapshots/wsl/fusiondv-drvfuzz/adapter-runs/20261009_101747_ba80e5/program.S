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
li x13, 0x67ba137bc02fc085
li x14, 0x71fbd67b952230d8
li x15, 0xfb5d247cf94a6e36
li x16, 0xdf8bbf39b0cdbbc6
li x17, 0xaf4f76127758b13b
li x18, 0xbbd7965e91b9f260
li x19, 0x9813c47fbf69fb5e
li x20, 0xe8c70bacea73e0e8
li x8, 0x29cd576d777dd5b8
fmv.d.x f13, x8
li x8, 0x522c19421e27a3e5
fmv.d.x f14, x8
li x8, 0xcaf01a5b77b02900
fmv.d.x f15, x8
li x8, 0x4b1af62a7b9b067f
fmv.d.x f16, x8
li x8, 0x7080aaa5121a9fe8
fmv.d.x f17, x8
li x8, 0xdb94cf6eba9a56c7
fmv.d.x f18, x8
li x8, 0xfa27e5d2a27579db
fmv.d.x f19, x8
li x8, 0xf5a879a51b72b46c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xfab2fdc95bbfee3
sd x10, 0(x9)
li x10, 0xeb273939042643f1
sd x10, 8(x9)
li x10, 0x87dfe8bae57fd77c
sd x10, 16(x9)
li x10, 0x9af361a48bbcfaf2
sd x10, 24(x9)
li x10, 0x9cd1f2ebfe599195
sd x10, 32(x9)
li x10, 0x2dfa32e5dcea62cd
sd x10, 40(x9)
li x10, 0xf5af8ed23cab7c2b
sd x10, 48(x9)
li x10, 0xf0acf22459d59ed
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f17, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x16, x19, 9
li x10, 2415919066
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x14, x16, (x10)
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 10(x10)
csrrs x14, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x17, x18, (x12)
fence.i
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x13, x15
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 12(sp)
fence.i
fli.s f18, -1.0
csrrs x14, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f16, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x17, x15, x17
li x13, 0 # SDModel boundary_value: integer boundary operand
addiw x14, x13, -1643
li x2, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x16, 0 # SDModel boundary_value: integer boundary operand
sll x17, x16, x20
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x14, x19
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 1(x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f14, f18, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.d f18, f13, f15
csrrs x15, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x17, x16
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x17, x18, (x12)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x15, x19, (x11)
fence.i
fence.i
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x14, 8(sp)
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x16, x15, x13
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x17, x17, 22
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f14, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x20, x13, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
sh3add x19, x13, x18
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 4(x12)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x16, x16, (x8)
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 7(x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f20, f19, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 0(x11)
fdiv.s f19, f19, f19, dyn
csrrs x20, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
cpopw x13, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 4(x10)
li x19, -1 # SDModel boundary_value: integer boundary operand
sh2add x18, x19, x13
li x20, -1 # SDModel boundary_value: integer boundary operand
mulhsu x15, x20, x17
fence.i
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x16, 16(sp)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x16, x15, x20
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x17, x16
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x13, x15, 51
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 9(x11)
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f16, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 4(x9)
li x17, -1 # SDModel boundary_value: integer boundary operand
sllw x17, x17, x13
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x14, x17
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x13, rtz
csrrs x17, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x16, x19, x20
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f13, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x15, x16, x16
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
maxu x13, x15, x16
fli.s f19, 0x1.0p-7
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x20, x14, -361
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x16, x17, x16
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x17, 14(x11)
li x17, 1 # SDModel boundary_value: integer boundary operand
binvi x14, x17, 41
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x17, rmm
csrrs x13, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x16, x14, (x8)
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 2(x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f19, f16, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
or x20, x15, x18
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x16, x14, 3
li x17, 1 # SDModel boundary_value: integer boundary operand
slt x19, x17, x14
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x15, x16
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclri x13, x16, 35
li x13, 1 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x12, 2415919062
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x19, x13, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f20, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919072
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x14, x19, (x12)
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x19, x19, x16
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sra x17, x15, x19
li x9, 2415919039
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x14, x16, (x9)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x13, x18, x13
li x13, 1 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
fence.i
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 14(x11)
csrrs x16, fflags, x0
c.li x17, -30
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x10)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x13, x14, x19
li x20, 0 # SDModel boundary_value: integer boundary operand
sext.b x19, x20
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x16, 9(x12)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x17, x17, x20
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x15, x19, (x12)
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x20, x14
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x14, 25
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x16, x20, 10
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f17, f14, f15, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x19, x17
fence.i
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x19, x17, -944
fsub.s f20, f17, f17, rtz
csrrs x19, fflags, x0
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f15, 13(x12)
csrrs x14, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x18, x20, (x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f18, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f20, f18, f19, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sltu x13, x17, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
srai x20, x14, 29
fmin.s f14, f19, f19
csrrs x16, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x19, x13, (x11)
fli.d f20, 0x1.0p-3
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f17, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f19, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x20, x17
fleq.d x13, f15, f17
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f20, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
srl x15, x13, x13
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f13, 8(x10)
csrrs x20, fflags, x0
li x9, 2415919037
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x20, x13, (x9)
li x16, 1 # SDModel boundary_value: integer boundary operand
bexti x15, x16, 52
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x16, x13, 12
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f14, f13, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x18, x16, (x8)
fltq.s x17, f14, f14
csrrs x16, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srl x18, x14, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
slt x16, x19, x19
c.ebreak
feq.d x14, f19, f19
csrrs x17, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x14, x13, (x8)
li x20, -1 # SDModel boundary_value: integer boundary operand
sltu x18, x20, x13
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x17, x20, -1714
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sra x19, x16, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f16, f13, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
binv x15, x15, x17
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x13, x17, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x16, x20, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f20, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
srliw x16, x13, 25
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f15, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 0(x10)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x17, dyn
csrrs x20, fflags, x0
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 3(x8)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x19, 63
li x9, 2415919063
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x16, x13, (x9)
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 0(sp)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 8(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f15, f16, f17, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x19, x17, 1557
fltq.d x14, f15, f17
csrrs x20, fflags, x0
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f16, 8(x9)
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f14, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x16, x16
li x15, -1 # SDModel boundary_value: integer boundary operand
c.or x14, x15
flt.s x17, f19, f19
csrrs x18, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x19, x13, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f20, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x20, x18
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
ctzw x16, x20
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 14(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f14, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x20, x16, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x19, x20, x13
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x19
csrrs x14, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x19, 0(sp)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x17, x18, x17
fmaxm.s f13, f14, f18
csrrs x15, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
orc.b x20, x17
fence.i
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x14, 4(sp)
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x13, 16(x11)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x13, x20, x17
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x13, x16
fence.i
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x18, x16, x17
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x16, x14, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f19, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 2(x9)
csrrs x14, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x13, x15
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f13, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x19, x20, x13
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x17, x20, (x9)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x14, 3
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x17, x18, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f15, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
max x19, x18, x17
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x19, x16
li x14, 0 # SDModel boundary_value: integer boundary operand
bext x13, x14, x17
li x16, 1 # SDModel boundary_value: integer boundary operand
mul x16, x16, x20
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x15, x20, x17
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x15
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
slt x17, x15, x15
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 1(x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -3523316949178835681 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -6314218793139566801 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f14, f17, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 8(sp)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x15, x15, x20
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x20, x16, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f19, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x19, -12
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x19, x18, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f17, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 4(sp)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.aq x13, x16, (x11)
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x13, dyn
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f15, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x15, x17, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f14, f20, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f16, f13, f20, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
feq.s x13, f15, f15
csrrs x20, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x13, 1 # SDModel boundary_value: integer boundary operand
srai x15, x13, 53
li x10, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x17, 4(x10)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addiw x20, x16, 1393
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x17, x20, (x9)
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srli x13, 7
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x13, x14
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 12(x11)
csrrs x19, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 16(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f19, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x13, x15
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 4(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f15, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f19, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sraw x20, x18, x18
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f14, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 3(x9)
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 15(x11)
csrrs x13, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.b x13, x14
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x20
csrrs x17, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x13, x19, 21
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x17, x16, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f20, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f18, x16
csrrs x13, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x17, x20
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x13, x17, x18
fmaxm.s f15, f15, f16
csrrs x18, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x15, dyn
csrrs x19, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x18, rdn
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x15, rmm
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f15, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f17, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.srai x13, 45
li x14, 1 # SDModel boundary_value: integer boundary operand
maxu x15, x14, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f18, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 2(x11)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x15, x13, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x15, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919055
li x13, 0 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x13, x17, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f20, f13, f16, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x18
csrrs x14, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x15, x15
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f16, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
sh2add x17, x16, x20
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x15, x19, x17
li x17, 1 # SDModel boundary_value: integer boundary operand
bclr x14, x17, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 0(x8)
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f16, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x13, x14, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f16, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 10(x10)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x15, x18, 25
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
binv x17, x20, x13
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x19, x14
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f18, 1(x8)
csrrs x13, fflags, x0
li x9, 2415919060
li x18, 0 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x18, x13, (x9)
li x14, 0 # SDModel boundary_value: integer boundary operand
xori x18, x14, 1270
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bext x16, x16, x13
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f14, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f19, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f14, 3(x8)
csrrs x17, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x17, x18
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x14, x15
fnmadd.d f19, f14, f14, f16, rne
csrrs x16, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x15, x18
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
addw x18, x13, x17
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x17, x20, x19
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x17, x20, (x10)
li x15, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x15, rtz
csrrs x17, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
srliw x18, x19, 2
li x17, 1 # SDModel boundary_value: integer boundary operand
addiw x13, x17, 1689
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f15, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x14, 61
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f15, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x16, x20, x14
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clzw x15, x19
li x19, 0 # SDModel boundary_value: integer boundary operand
slti x14, x19, -495
fli.s f13, 8.0
csrrs x15, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x13, -24
fence.i
fence.i
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f14, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x18, x14, x20
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x16, x17
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x16, x20, x19
li x19, 1 # SDModel boundary_value: integer boundary operand
sltu x13, x19, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 5(x9)
c.ebreak
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x19, x19, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f13, f20, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f18, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 10(x11)
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 13(x8)
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f14, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f15, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919051
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x15, x15, (x11)
li x9, 2415919056
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x14, x16, (x9)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x14, 16(sp)
fle.d x17, f16, f16
csrrs x13, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.andi x13, 29
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f19, f14, f13, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
lui x14, 499712
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x15, -11
li x15, -1 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
li x18, -1 # SDModel boundary_value: integer boundary operand
min x13, x18, x15
li x19, 4709862763927760318
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x14, dscratch0, x19
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xor x15, x20, x14
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x20, x14
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x13
csrrs x17, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x13, x19, 54
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
xori x18, x18, -780
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x19, x13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x14, x15, x14
fminm.s f16, f13, f14
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x16, x15, (x12)
fmaxm.s f13, f18, f19
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x13, x14
fence.tso
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f14, f15, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x19, -1 # SDModel boundary_value: integer boundary operand
mulhu x18, x19, x20
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add x14, x19, x19
li x20, 1 # SDModel boundary_value: integer boundary operand
bclri x16, x20, 6
li x19, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x19
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f15, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x17, x18, (x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f15, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919041
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x19, x16, (x8)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x18, 55
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srli x17, x13, 36
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 3375767498 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4082517020 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f20, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.ebreak
fmax.s f13, f16, f16
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f16, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x13, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f14, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.b x17, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f14, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f18, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.tso
li x17, -1 # SDModel boundary_value: integer boundary operand
ctz x19, x17
li x18, -4426663677006154266
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x18, instret, x18
li x15, 0 # SDModel boundary_value: integer boundary operand
andi x17, x15, -1498
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
div x16, x19, x17
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x19, rtz
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f14, f17, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
or x16, x13, x18
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addi x19, x13, -315
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x14, x13, -977
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x17, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x15, x18, x13
fmaxm.s f20, f14, f16
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f13, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x20, 12(x11)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x17
csrrs x15, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 0(x8)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x18, x19, (x10)
li x20, -1 # SDModel boundary_value: integer boundary operand
bexti x15, x20, 46
li x19, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x19
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f13, f18, f20, f14, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f14, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
addw x13, x18, x17
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x19, x14, (x10)
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x17, rdn
csrrs x19, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mulw x18, x19, x14
c.ebreak
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 16(x9)
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmax.s f19, f18, f18
csrrs x15, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x16, x18, 27
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x20, rtz
csrrs x16, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
addw x15, x16, x18
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x15, x15, (x8)
lui x16, 790528
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x18, x20, x20
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x18, x15, (x10)
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x14, rtz
csrrs x20, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x17, x17, (x11)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
bext x13, x15, x19
li x15, -1 # SDModel boundary_value: integer boundary operand
minu x19, x15, x13
fence irw, ir
li x14, 0 # SDModel boundary_value: integer boundary operand
bclri x15, x14, 26
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -1736488631316318768 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f19, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f13, f15, f16, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
fli.d f14, 3.0
csrrs x15, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x16
csrrs x13, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctzw x20, x18
c.li x14, 4
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x18, x17, x17
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x17, x17, (x9)
fli.d f14, 0x1.0p-16
csrrs x13, fflags, x0
fence.i
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 6(x8)
csrrs x18, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x20, x18
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x19, 12(x10)
li x13, -1 # SDModel boundary_value: integer boundary operand
min x18, x13, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f16, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x13, -12
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x16, x15, 22
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fleq.d x18, f19, f17
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f15, f19, f14, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
fmsub.s f18, f18, f18, f18, dyn
csrrs x15, fflags, x0
lui x17, 450560
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 4(x11)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
andi x18, x17, -975
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x13, x17, 34
li x15, 1 # SDModel boundary_value: integer boundary operand
zext.h x19, x15
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x15, 50
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f13, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x19, x15, 28
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f17, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f20, f19, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x16, x15, 59
c.li x16, -16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f16, f15, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
sllw x14, x17, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f13, f14, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x18, x20, x18
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x18, x13
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x19
csrrs x19, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x17, x16, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f13, 14(x11)
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x16, f17, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x18, x18, x16
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 2(x9)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x18, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f15, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f19, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
bexti x18, x15, 4
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x18, x16, x17
fence.tso
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x19, x17
li x18, -9223372036854775787
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrw x17, mcause, x18
fence.i
li x14, 0 # SDModel boundary_value: integer boundary operand
c.andi x14, 13
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x17, dyn
csrrs x20, fflags, x0
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x15, 11(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x18
csrrs x19, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x17, x15
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 4(x12)
li x8, 2415919067
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x19, x13, (x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f16, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fnmsub.s f20, f19, f19, f17, dyn
csrrs x19, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
addiw x18, x13, -803
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x15, x15, 4
li x11, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x13, 2(x11)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x14, x16, 50
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
sltu x14, x18, x16
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x19, x14, (x12)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x16, rne
csrrs x20, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x15, 15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919050
li x19, -1 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x19, x20, (x11)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d x13, x19, (x12)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x18, x14, 6
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f14, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
xor x13, x15, x15
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x14, 16(x11)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 16(sp)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctzw x17, x15
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x13, x19, (x12)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x20, x19, (x10)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w x18, x13, (x10)
li x12, 2415919037
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x20, x15, (x12)
fsub.d f15, f16, f16, rmm
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f16, f17, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x13, 46
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x18, rup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f13, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x14, 34
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x19, x17, (x9)
li x19, -1 # SDModel boundary_value: integer boundary operand
and x14, x19, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f19, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x20, x19, (x10)
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x17, x19
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x18, x14
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 3(x8)
csrrs x15, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sll x16, x14, x16
li x16, -1 # SDModel boundary_value: integer boundary operand
max x19, x16, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f20, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fltq.s x14, f15, f18
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f20, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sra x17, x20, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f17, f15, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x19, x18, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f13, f17, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
sra x14, x14, x15
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x18, x14, 8
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x20, 1 # SDModel boundary_value: integer boundary operand
xori x18, x20, -1569
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f17, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f16, 0(x12)
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f15, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d x13, x14, (x8)
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 12(x12)
csrrs x20, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
ctzw x14, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f19, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
addw x20, x19, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x17, x17, (x8)
fltq.d x19, f15, f20
csrrs x18, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.mv x13, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x19, x13, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f14, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f14, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x17, x13
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x17, x13, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f15, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x16, x16, x20
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add x16, x20, x20
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x17, 31
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 16(x9)
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
minu x13, x14, x15
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x19, x15, -1005
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x19, x20, x14
fltq.s x19, f17, f19
csrrs x14, fflags, x0
fence.tso
li x16, 0 # SDModel boundary_value: integer boundary operand
xori x18, x16, 950
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x18, x13, (x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f19, f13, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 12(sp)
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x19, x17
li x19, -1 # SDModel boundary_value: integer boundary operand
slt x16, x19, x19
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x19, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
srl x20, x13, x13
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x16, x18, x13
fltq.s x18, f19, f19
csrrs x13, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x14, x13, -922
li x10, 2415919059
li x16, -1 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x16, x19, (x10)
fence.i
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x14, x15, 42
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f20, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
min x18, x16, x13
li x16, -1 # SDModel boundary_value: integer boundary operand
sext.b x16, x16
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
and x14, x17, x20
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x16, x16, (x8)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 0(x12)
csrrs x15, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f19, f15, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x14, x20, x19
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 14(x10)
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
div x16, x19, x16
c.ebreak
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f16, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.s f16, f16, f20
csrrs x15, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 12(x12)
csrrs x20, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x18, x13, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f17, f19, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f16, f18, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919062
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x13, x16, (x11)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
slli x15, x18, 6
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
xor x18, x15, x14
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x16, x19, 52
li x17, 1 # SDModel boundary_value: integer boundary operand
xor x18, x17, x13
li x18, -1 # SDModel boundary_value: integer boundary operand
xor x20, x18, x14
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 1(x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f16, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.aq x19, x19, (x9)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x13, x16
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 16(x12)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x20, x15, x16
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x15, dyn
csrrs x14, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
srlw x13, x20, x20
fnmsub.d f20, f13, f13, f13, rmm
csrrs x20, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x16, x17, x16
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x18, x14, x16
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x20, x18
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x14, 6(x11)
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 13(x9)
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
binv x14, x14, x19
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x17, rdn
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x20
csrrs x19, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x13, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 5398792897993438856 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 7837106252667154399 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f16, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f19, f17, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 12(x8)
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x18, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x18
csrrs x15, fflags, x0
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 8(x10)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x13, x20, x13
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 9(x12)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 0(x11)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x20
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0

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