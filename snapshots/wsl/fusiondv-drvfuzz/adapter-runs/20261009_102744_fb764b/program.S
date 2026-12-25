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
li x13, 0x577f84f4347568d7
li x14, 0x56cb821fc3460e9f
li x15, 0x2e511a706c64eba9
li x16, 0x6ac7774f326366
li x17, 0x20e1d90158ee262c
li x18, 0xcf13c75c5e29762d
li x19, 0xf9f0411dba690a36
li x20, 0x8dcb9ee844a06417
li x8, 0xa67c27fb82b84be6
fmv.d.x f13, x8
li x8, 0xae456faea7ebed98
fmv.d.x f14, x8
li x8, 0xf28fac3f8cfc79c3
fmv.d.x f15, x8
li x8, 0x61dd34cb5e323236
fmv.d.x f16, x8
li x8, 0xa73337c4a50cc26d
fmv.d.x f17, x8
li x8, 0x563b918807bb18e6
fmv.d.x f18, x8
li x8, 0x3595e23a119f2aa1
fmv.d.x f19, x8
li x8, 0x5c36dd9e946a4e8c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x21c24ef4aa569bb6
sd x10, 0(x9)
li x10, 0xfa6922bd17f4ef1f
sd x10, 8(x9)
li x10, 0x8da1918388e3f940
sd x10, 16(x9)
li x10, 0xd7eccdc5c6e4b09a
sd x10, 24(x9)
li x10, 0xf89c631512b51134
sd x10, 32(x9)
li x10, 0x4a2c94d0cf4076ab
sd x10, 40(x9)
li x10, 0xdad4c63b41c74c47
sd x10, 48(x9)
li x10, 0xd8b971f9a51e1093
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x16, x17, -1553
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x13, x13
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x18, x20, 13
li x15, 1 # SDModel boundary_value: integer boundary operand
mul x20, x15, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f20, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fltq.s x15, f14, f16
csrrs x17, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
ctzw x16, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f19, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
srli x15, x15, 43
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.h x20, x20
fli.d f20, 0x1.0p-8
csrrs x18, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
add x15, x17, x20
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f14, 0(x10)
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f18, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
add x16, x20, x14
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
addw x14, x16, x15
li x12, 2415919063
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x14, x19, (x12)
li x17, -1 # SDModel boundary_value: integer boundary operand
ctz x13, x17
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x17, x19, (x10)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x13, x14, x20
li x20, 1 # SDModel boundary_value: integer boundary operand
sraiw x14, x20, 8
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x14, 24
li x17, 1 # SDModel boundary_value: integer boundary operand
zext.h x14, x17
li x20, 0 # SDModel boundary_value: integer boundary operand
bset x19, x20, x15
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x20, rtz
csrrs x18, fflags, x0
fence.i
fnmsub.s f18, f17, f19, f19, rup
csrrs x18, fflags, x0
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 6(x10)
li x19, 1 # SDModel boundary_value: integer boundary operand
ctz x19, x19
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 4(sp)
fleq.d x14, f17, f20
csrrs x13, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
c.addi x17, 15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4161656618 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 25416531 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f19, f17, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 15(x12)
li x20, 1 # SDModel boundary_value: integer boundary operand
sraiw x14, x20, 21
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f14, 16(x10)
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -8938915606159968466 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f18, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f17, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x13, 13(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f19, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x13, 43
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x16, x14, x16
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x19
csrrs x19, fflags, x0
c.ebreak
li x19, -1 # SDModel boundary_value: integer boundary operand
ori x17, x19, -1254
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f19, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fleq.s x20, f19, f16
csrrs x20, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x20
csrrs x20, fflags, x0
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f16, 2(x12)
csrrs x20, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.rl x14, x15, (x9)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x13, dyn
csrrs x15, fflags, x0
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f17, 10(x9)
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f16, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x18, x20, x16
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x19, x16, 59
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
bclr x15, x17, x13
li x20, -1 # SDModel boundary_value: integer boundary operand
sra x20, x20, x15
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x17, x19
c.li x14, 10
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f20, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f19, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f16, f14, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f20, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x17, dyn
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x13, x17, (x10)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x16, x14, x17
li x14, 0 # SDModel boundary_value: integer boundary operand
c.addi x14, 20
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f19, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f19, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x20, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f18, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x18
csrrs x16, fflags, x0
fli.s f15, 8.0
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f16, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fsgnjx.d f14, f20, f20
csrrs x14, fflags, x0
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x16, 4(x8)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x16, dyn
csrrs x13, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
ori x19, x17, 1571
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f20, f19, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x15, dyn
csrrs x16, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x19, x14
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f14, f19, f20, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x15, x19, x13
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x13, 3(x9)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.and x14, x15
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x17, x13, 5
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x17, rup
csrrs x14, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
add x18, x16, x19
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f13, 0(x9)
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sll x15, x13, x18
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x16
csrrs x14, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x19, x15, x14
li x10, 2415919055
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x20, x20, (x10)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.aq x14, x17, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f18, f14, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.rl x20, x17, (x10)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x18, x19, (x12)
li x19, 0 # SDModel boundary_value: integer boundary operand
mulh x20, x19, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f13, f18, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f18, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x16, x17, x20
li x15, 0 # SDModel boundary_value: integer boundary operand
binv x16, x15, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f18, f19, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x17
csrrs x18, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x13, x20
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x17, x16, x18
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x18, x18, x16
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x20, 0(sp)
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x20, 12(x12)
fmin.s f15, f18, f18
csrrs x14, fflags, x0
fence.i
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x20, x20, (x10)
li x11, 2415919069
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x17, x14, (x11)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d x15, x18, (x9)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x14, x18, 1877
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x16, x18
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x13, x16, (x11)
fdiv.d f17, f20, f20, rdn
csrrs x15, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
c.mv x20, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f13, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x18, x20, (x9)
fltq.d x14, f16, f17
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
binv x14, x17, x18
li x14, 1 # SDModel boundary_value: integer boundary operand
c.and x15, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x14, x15, 1059
li x14, -1 # SDModel boundary_value: integer boundary operand
andi x18, x14, -556
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x20, x15, x17
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x18, x19, (x10)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x17, x19, x13
li x19, 0 # SDModel boundary_value: integer boundary operand
binv x17, x19, x17
li x20, -1 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x20, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f18, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x17, x14, x16
li x18, 1 # SDModel boundary_value: integer boundary operand
sraiw x13, x18, 20
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x17, x18, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f15, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence i, io
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x13, x17, x17
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f15, 13(x8)
csrrs x20, fflags, x0
fmin.s f17, f20, f20
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f15, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x15, x17, x17
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x20, x19, (x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f15, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x19, x15, (x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f17, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x17, x17, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f19, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x14, rdn
csrrs x18, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x18, x19, 4
li x11, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 7(x11)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x14, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f13, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x18, x17
c.ebreak
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f14, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f18, f16, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x18, dyn
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f16, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x19, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f19, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x15, x14, 47
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f19, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919041
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x14, x17, (x9)
fltq.s x20, f14, f14
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x15, rtz
csrrs x16, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x13, x16, x18
fence.i
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x13, x15, -1628
c.ebreak
li x14, -1 # SDModel boundary_value: integer boundary operand
binvi x17, x14, 16
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x16, 2(x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f18, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d x15, x17, (x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f20, f17, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.nop
li x18, -1 # SDModel boundary_value: integer boundary operand
addiw x14, x18, 784
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
and x19, x16, x18
li x18, 1 # SDModel boundary_value: integer boundary operand
srai x17, x18, 0
li x16, 0 # SDModel boundary_value: integer boundary operand
mulh x13, x16, x19
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x19, x14, (x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f18, f16, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x18, rtz
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f16, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.tso
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x16, x20, (x10)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x17, x18, 23
li x11, 2415919035
li x16, 1 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x16, x13, (x11)
fence.i
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x19
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.and x15, x14
li x8, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 11(x8)
csrrs x13, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x13, 8(sp)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srliw x14, x16, 6
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f16, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 14(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 12(x8)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
addi x16, x14, 453
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x17, x17, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f20, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sll x19, x16, x19
li x14, 1 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 14(x11)
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 7(x9)
fnmsub.d f16, f15, f15, f15, dyn
csrrs x18, fflags, x0
fminm.d f13, f13, f14
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f18, f14, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x15, x14, -1610
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f16, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
fence.i
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x14, x19
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bset x17, x15, x13
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x20, rne
csrrs x17, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x16, rmm
csrrs x14, fflags, x0
c.li x13, -4
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f15, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x19, x18
fmaxm.d f15, f18, f20
csrrs x17, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 16(sp)
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 15(x9)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x13, -13
fence.i
fltq.d x19, f13, f15
csrrs x18, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sllw x18, x19, x17
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x17, x16
li x19, -1 # SDModel boundary_value: integer boundary operand
orc.b x18, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f13, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fminm.s f15, f16, f13
csrrs x14, fflags, x0
fmadd.s f17, f18, f18, f13, dyn
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f16, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
slti x18, x19, 86
li x18, -1 # SDModel boundary_value: integer boundary operand
sltu x14, x18, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f14, f14, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x19, x17, 6
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x16, 43
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x15, x20, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f15, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
minu x14, x20, x13
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
andi x18, x16, -167
c.ebreak
li x10, 2415919035
li x13, 0 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x13, x18, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f19, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
srl x20, x16, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x19, 0 # SDModel boundary_value: integer boundary operand
c.addiw x19, -9
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x17, x19, (x11)
li x9, 2415919066
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x14, x13, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f18, f17, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f17, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f19, x17, dyn
csrrs x17, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
addw x20, x19, x17
li x17, 1 # SDModel boundary_value: integer boundary operand
mulhu x14, x17, x15
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x17, x14, 54
li x13, 1 # SDModel boundary_value: integer boundary operand
minu x20, x13, x16
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x20, 11(x12)
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 8(x11)
li x13, 0 # SDModel boundary_value: integer boundary operand
minu x20, x13, x15
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x16, 0(sp)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x16, x19, 26
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x17, x15, (x12)
fminm.s f17, f13, f17
csrrs x19, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 8(sp)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x19, x20
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x15, x18, x16
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x16, x13, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f13, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
bset x15, x17, x16
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
or x14, x16, x20
li x17, 1 # SDModel boundary_value: integer boundary operand
binv x17, x17, x13
li x13, 1 # SDModel boundary_value: integer boundary operand
sh1add x20, x13, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f19, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f17, f20, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x15, x13, x17
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ctz x15, x17
fence.i
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
slt x18, x18, x20
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 12(x10)
fmaxm.d f19, f19, f13
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f14, f19, f14, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
addw x18, x20, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x20, x18, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 12(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fminm.d f19, f20, f13
csrrs x20, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
min x19, x13, x19
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x16, x14, (x10)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x18, x17, x20
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x15
csrrs x19, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.b x13, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
c.nop
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f17, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
slliw x19, x15, 7
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f19, f14, f17, f16, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x16, x18, x17
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x19, rne
csrrs x14, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
addi x18, x13, -506
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x19, x19, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f19, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x16, x14, x20
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.li x18, 17
li x15, -1 # SDModel boundary_value: integer boundary operand
bext x19, x15, x16
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x20, x18
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.rl x19, x15, (x11)
li x15, 1 # SDModel boundary_value: integer boundary operand
c.andi x15, -16
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x14, rdn
csrrs x15, fflags, x0
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x19, 6(x9)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x16, x17
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x15, rtz
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f15, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x15, x13
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 8(x10)
fence ow, iow
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 8(x9)
csrrci x13, dpc, 16
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x18, rtz
csrrs x16, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.aq x15, x15, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f15, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
lui x19, 458752
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x15, x17, (x8)
li x17, -1 # SDModel boundary_value: integer boundary operand
sraiw x18, x17, 26
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 9(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x17, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fleq.s x16, f20, f13
csrrs x15, fflags, x0
fence.i
li x18, 0 # SDModel boundary_value: integer boundary operand
xor x18, x18, x18
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x19, x16, (x12)
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x15, 12(x10)
li x15, 0 # SDModel boundary_value: integer boundary operand
mulh x14, x15, x17
fdiv.d f20, f14, f14, rne
csrrs x17, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x13, x16, x14
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clz x15, x20
c.lui x20, 0x5
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x19, x16
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x19, rne
csrrs x20, fflags, x0
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x15, x15
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
srl x18, x13, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f17, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x15, rup
csrrs x18, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x14, x20
li x17, -1 # SDModel boundary_value: integer boundary operand
bexti x20, x17, 47
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x20, x20
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x20
csrrs x17, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x15, x15, x19
li x15, -1 # SDModel boundary_value: integer boundary operand
sltu x20, x15, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f13, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x16, x13, (x9)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x14, x18, 13
fltq.s x19, f17, f17
csrrs x15, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x16
csrrs x17, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x13, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f18, f20, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
bclr x18, x16, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f13, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 29
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x20, fcsr, x18
fli.s f16, 0.4375
csrrs x13, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sext.h x19, x15
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x16, x19, x18
c.ebreak
fmax.d f18, f14, f14
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f19, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.aq x19, x18, (x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.aq x18, x20, (x10)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x13, 61
li x8, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 2(x8)
csrrs x13, fflags, x0
fmaxm.d f16, f16, f17
csrrs x14, fflags, x0
li x10, 2415919037
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x17, x20, (x10)
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x13, 5(x9)
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x19, dyn
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 1(x12)
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 8(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f14, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x15, x19, x15
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 16(x10)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f16, f20, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.rl x13, x15, (x11)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x14, 8(sp)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x13, x20, x18
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 13(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f13, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpop x16, x16
li x15, -9223372036854775792
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrw x14, mcause, x15
li x14, 0 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x13, 0 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x16, x15, x17
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x13, x13, 2
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x13, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f17, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x14, 17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f17, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add x16, x17, x18
li x19, -1 # SDModel boundary_value: integer boundary operand
mulh x18, x19, x19
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x17, 51
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x18, x17, x20
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x13, -20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f17, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919063
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x18, x15, (x11)
lui x17, 24576
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.aq x15, x14, (x9)
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 12(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f15, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 6(x10)
li x18, 0 # SDModel boundary_value: integer boundary operand
sllw x13, x18, x18
c.nop
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 8(x8)
li x17, 1 # SDModel boundary_value: integer boundary operand
bclri x20, x17, 56
fence.i
c.nop
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
and x15, x15, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x20, x15, x14
fmaxm.s f16, f18, f15
csrrs x14, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srai x14, 61
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f19, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
bexti x20, x14, 53
li x11, 2415919071
li x13, 1 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x13, x17, (x11)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x15, x17, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f18, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x20, x18, 0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x15, x18
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x20, x14
fence.i
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x19, dyn
csrrs x16, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w x14, x13, (x10)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 0(sp)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x16, x19
li x10, 2415919069
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x19, x20, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x14, x17, 977
fminm.d f18, f20, f16
csrrs x14, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x18, x14, x13
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x14, x19
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 2(x10)
csrrs x15, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
or x19, x18, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f15, f16, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f20, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.s f20, f14, f16
csrrs x14, fflags, x0
fence.i
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
bset x13, x17, x20
c.lui x13, 0xfffef
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 16(x12)
li x15, 1 # SDModel boundary_value: integer boundary operand
addi x17, x15, 1351
fdiv.s f19, f15, f15, rdn
csrrs x19, fflags, x0
c.li x19, 15
li x17, -1 # SDModel boundary_value: integer boundary operand
addiw x14, x17, 699
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add.uw x16, x18, x17
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w x13, x14, (x9)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x19, 10
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f17, f14, f19, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x19, x20, 45
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f18, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f13, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.ebreak
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
add x20, x15, x14
li x20, 1 # SDModel boundary_value: integer boundary operand
c.mv x14, x20
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x16, x15
li x19, 0 # SDModel boundary_value: integer boundary operand
sh1add x13, x19, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x13, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
c.lui x15, 0xffff5
li x16, -1 # SDModel boundary_value: integer boundary operand
orc.b x14, x16
li x8, 2415919071
li x14, -1 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x14, x14, (x8)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x16, x13, (x11)
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 8(x10)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x19, x20
fltq.d x17, f16, f15
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f19, f16, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f20, 14(x8)
csrrs x17, fflags, x0
fmaxm.s f14, f19, f16
csrrs x13, fflags, x0
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x14, 14(x11)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
slt x13, x20, x19
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x18, x20
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
minu x16, x15, x15
fmaxm.d f20, f20, f17
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.lui x20, 0xffff4
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f13, f17, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmadd.d f20, f14, f13, f13, dyn
csrrs x19, fflags, x0
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x18, 4(sp)
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x17, dyn
csrrs x20, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x17
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f18, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x20, x18, x13
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x13, 13(x11)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x16, x17, (x9)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x13, x17, x20
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
xori x15, x13, 173
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x16, dyn
csrrs x20, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x18, x18
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x15, x20, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f17, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 916448973 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 3247261927 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f18, f14, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x16, x13, x19
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 9(x11)
csrrs x18, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
mulw x13, x20, x19
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x20
csrrs x15, fflags, x0
li x9, 2415919041
li x19, 1 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x19, x14, (x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x14, x13, x13
li x16, 0 # SDModel boundary_value: integer boundary operand
maxu x19, x16, x18
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x14, x17, x16
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x13, 4(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x14, x18
li x8, 2415919060
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x15, x13, (x8)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x13, x20, x15
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x16, dyn
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f16, f19, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f15, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f17, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulh x20, x15, x16
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x18
csrrs x17, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x20, 12(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x13, 0(sp)
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f19, x18, dyn
csrrs x17, fflags, x0
fence.i
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x13, 4(sp)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x20, x18
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x17, x16
li x18, 1 # SDModel boundary_value: integer boundary operand
c.addiw x18, 21
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x13, x13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
andi x15, x13, 1937
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f13, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x20, x13, x18
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
add x20, x13, x20
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x20, x17, 22
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f13, f20, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x18, rmm
csrrs x14, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x20, x17, 24
lui x17, 978944
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f16, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x14, 7(x12)
li x11, 2415919040
li x17, -1 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x17, x18, (x11)
fltq.s x16, f16, f18
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1893233796933536281 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4123624878248871634 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f14, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x16, x19
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x18, x17, x15
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
mul x15, x19, x18
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f19, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
mulw x14, x18, x14
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x14, x20, (x8)
li x16, 0 # SDModel boundary_value: integer boundary operand
sra x16, x16, x20
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x17, x17
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x18, x18, 115
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 4(sp)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x20, x18, x18
li x20, 1 # SDModel boundary_value: integer boundary operand
cpopw x18, x20
li x17, -1 # SDModel boundary_value: integer boundary operand
and x14, x17, x20
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x17, 8(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f16, f14, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f20, f19, f14, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
feq.s x14, f17, f17
csrrs x19, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x20, x17, x15
li x18, -1 # SDModel boundary_value: integer boundary operand
mul x17, x18, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f14, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x15, x18, -19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x18, x14, x17
li x19, 0 # SDModel boundary_value: integer boundary operand
bclri x17, x19, 29
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x18, x19, x14
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.aq x19, x13, (x10)
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srli x15, 60
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x19, x19
li x13, 0 # SDModel boundary_value: integer boundary operand
cpop x20, x13
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x16
csrrs x19, fflags, x0
c.lui x15, 0x15
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 9(x9)
csrrs x15, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
and x15, x16, x13
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x20, x16, x14
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f15, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x17, x13
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f20, f18, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsgnjn.d f13, f17, f17
csrrs x18, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x18, x18, -1823
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x13, 3(x8)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x14, x17, x15
li x10, 2415919063
li x17, 0 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x17, x17, (x10)
li x11, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 11(x11)
fence.i
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d x14, x17, (x12)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x20, x16, x19
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x16, x14, x16
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x16, x14, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 5796687789459870319 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4328507110643389221 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f15, f19, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
subw x14, x16, x19
fence i, w
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x19, rdn
csrrs x15, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x19, x20, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -7088109374090309178 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f19, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f19, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x13, -10
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 0(x11)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f14, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x18, x17, 18
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f20, f13, f17, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 16(sp)
fsgnjn.d f19, f15, f15
csrrs x15, fflags, x0
fence i, i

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