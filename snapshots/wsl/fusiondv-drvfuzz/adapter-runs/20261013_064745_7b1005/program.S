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
li x13, 0xfcf839dcff356b88
li x14, 0x7c642c779885f4a3
li x15, 0xedf2070f72fb9813
li x16, 0xe9b5577536f4c06a
li x17, 0x561bc54c61074ed
li x18, 0x50a8b229883f4b55
li x19, 0xb89145b433a99546
li x20, 0xcb3c9add9e3afda0
li x8, 0xb174383ab54d7489
fmv.d.x f13, x8
li x8, 0x8dcd41b0c30bc7e5
fmv.d.x f14, x8
li x8, 0x2f28ce34eb733249
fmv.d.x f15, x8
li x8, 0xef4a6678d908f27f
fmv.d.x f16, x8
li x8, 0xbee46d8bc2ee8818
fmv.d.x f17, x8
li x8, 0x24614182798be87b
fmv.d.x f18, x8
li x8, 0x2424ac499b26f569
fmv.d.x f19, x8
li x8, 0xd1f62b57489fdb91
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x828f961a6a81c40
sd x10, 0(x9)
li x10, 0x6677cc6f87d44fd6
sd x10, 8(x9)
li x10, 0xd0255899e0a8f68e
sd x10, 16(x9)
li x10, 0x851ddd2452cf2345
sd x10, 24(x9)
li x10, 0x65fbb78358597fbf
sd x10, 32(x9)
li x10, 0x28d636a34822d027
sd x10, 40(x9)
li x10, 0x28094654c0d022b5
sd x10, 48(x9)
li x10, 0x58123506df4d69fd
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f16, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f15, f13, f17, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
slli.uw x18, x13, 8
li x14, -1 # SDModel boundary_value: integer boundary operand
sh1add x14, x14, x14
fli.s f20, 2.0
csrrs x19, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x14, x15, x13
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.aq x15, x14, (x11)
li x11, 2415919065
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x17, x16, (x11)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f15, f18, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f16, f17, f13, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f17, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x20, x14, x16
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x16, x19, x18
li x11, 2415919062
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x17, x16, (x11)
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x14, 12(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
fmadd.d f13, f19, f16, f16, rmm
csrrs x17, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x14, rdn
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f18, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srai x13, x13, 62
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f14, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 8(sp)
li x14, 0 # SDModel boundary_value: integer boundary operand
clzw x14, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 4(x10)
csrrs x19, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x13, x16
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.aq x20, x17, (x11)
fleq.s x20, f14, f19
csrrs x15, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x18, x20
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x16, x14
fltq.s x14, f17, f19
csrrs x20, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.aq x15, x18, (x8)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x13, x13, x13
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
bext x16, x18, x14
li x17, 1 # SDModel boundary_value: integer boundary operand
bext x18, x17, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f15, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fle.d x16, f16, f16
csrrs x14, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x15, x18, x13
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f14, f19, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x13, x17, x19
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x18, x16, -266
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f13, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x18, x16
fnmadd.d f19, f13, f14, f14, rne
csrrs x15, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x16, x16
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f19, f13, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence w, rw
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x17, x19, x20
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 8(x10)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x18, x13, (x9)
li x16, -1 # SDModel boundary_value: integer boundary operand
bclr x14, x16, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 0(x9)
li x2, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f16, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x19, 4(sp)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x15, dyn
csrrs x20, fflags, x0
fmaxm.s f19, f13, f18
csrrs x20, fflags, x0
li x20, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x20, x16
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 7(x9)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x18, x20, (x12)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x18, x20, x13
c.ebreak
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f19, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
max x13, x16, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f13, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x17, x13
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x20, x16, x13
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x13, x17, x13
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 16(x11)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x20, x18, -566
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x18, x20
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f17, f14, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 15(x12)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x14, -19
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f16, 4(x10)
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sltiu x19, x15, 1733
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 0(sp)
csrrci x15, cycle, 9
fleq.d x15, f15, f19
csrrs x16, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x17, dyn
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f13, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 9(x10)
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x17
csrrs x16, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
max x17, x14, x19
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x18, -30
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x16, x19, (x10)
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remu x19, x14, x16
li x12, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 13(x12)
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 4(x12)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctzw x14, x20
fence.tso
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f20, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f16, f20, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x15, rdn
csrrs x13, fflags, x0
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f17, 13(x11)
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f14, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f16, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919055
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x20, x18, (x11)
fminm.s f13, f13, f13
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f16, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
lui x16, 495616
li x11, 2415919046
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x19, x13, (x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f13, f14, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x19, x18, x13
c.nop
li x14, 0 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x18, x17, x13
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x18, x15
li x10, 2415919059
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x17, x14, (x10)
li x9, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f13, 9(x9)
csrrs x17, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x14, x17, (x12)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x13, 18
li x20, -1 # SDModel boundary_value: integer boundary operand
sh1add x18, x20, x18
feq.s x13, f13, f13
csrrs x19, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x13, x15, x15
fmsub.d f17, f15, f15, f15, rne
csrrs x18, fflags, x0
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x14, 1(x12)
li x14, -1 # SDModel boundary_value: integer boundary operand
srliw x14, x14, 6
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x17, 7(x12)
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 6(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 3(x12)
fence.i
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x18, x18, x14
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x18, x13
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f14, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x17, x14, (x11)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
slt x13, x14, x20
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x20, x18, (x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f13, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x16, x19
lui x20, 540672
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x13
csrrs x16, fflags, x0
fmaxm.d f18, f17, f15
csrrs x19, fflags, x0
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x16, x16, x16
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x16, x16
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x13, x20, x19
fnmsub.s f20, f18, f16, f16, rdn
csrrs x13, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
maxu x19, x17, x18
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x13, 7(x8)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srai x13, 55
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x13, x15, 25
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 14(x8)
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f18, 15(x10)
csrrs x16, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.rl x19, x18, (x9)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x16, x15, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2113925348 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1436394817 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f16, f17, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x19, x16, (x8)
li x15, -2648438126873103514
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x16, mscratch, x15
fmaxm.s f20, f15, f19
csrrs x18, fflags, x0
fence.i
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x19
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f17, f19, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.andi x13, 10
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x17, x18, x20
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f14, f17, f14, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
max x14, x19, x20
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.rl x15, x19, (x10)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d x15, x17, (x10)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x16, x14, -941
li x16, -1 # SDModel boundary_value: integer boundary operand
binvi x14, x16, 34
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x20, x19, x19
li x14, 1 # SDModel boundary_value: integer boundary operand
c.and x15, x14
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x20, x19, 0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x20, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f18, f15, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
orc.b x18, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f14, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
add.uw x17, x16, x13
li x20, -1 # SDModel boundary_value: integer boundary operand
ctzw x19, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f15, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x13, x16
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x19, x16, x17
li x8, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x17, 2(x8)
fltq.d x19, f20, f20
csrrs x13, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.or x15, x13
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x16, x20
li x16, 1 # SDModel boundary_value: integer boundary operand
sub x13, x16, x15
fli.d f19, 2.5
csrrs x13, fflags, x0
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f16, 13(x9)
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
xori x16, x13, 498
li x20, -1 # SDModel boundary_value: integer boundary operand
bseti x14, x20, 7
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
or x18, x13, x16
c.nop
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x14, x17, x18
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 16(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f20, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x17, x14, x17
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x18, x18, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x14, 0(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f14, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f18, x18
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.addi x13, -29
li x15, -1 # SDModel boundary_value: integer boundary operand
subw x15, x15, x13
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x16, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.s x13, f19, f18
csrrs x20, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x14, x15, 9
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f15, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 16(sp)
li x12, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x17, 2(x12)
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 1(x12)
fli.s f19, min
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1531484886 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 3465012431 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f13, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x18, x16, (x8)
li x11, 2415919067
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x18, x13, (x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f15, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919053
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x13, x15, (x9)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x18, x20, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f13, f17, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x20, x16, 1453
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
subw x15, x18, x17
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x16, x17, 11
li x9, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x14, 6(x9)
li x13, 1 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f16, f18, f19, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f18, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binv x16, x17, x18
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f20, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
addi x16, x16, 557
li x19, 1 # SDModel boundary_value: integer boundary operand
addiw x16, x19, -2036
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x13, x15, 19
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x18, x18, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x14, x19, (x9)
li x12, 2415919059
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x18, x13, (x12)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x17, x18, (x9)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x17, x14
li x15, -1 # SDModel boundary_value: integer boundary operand
cpop x16, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.s f15, f15, f19
csrrs x14, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
clz x15, x19
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
ctz x13, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 4(x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f19, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f14, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x16, x20, x20
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x20, x19, (x9)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x19, x20, (x8)
li x13, 1 # SDModel boundary_value: integer boundary operand
cpop x16, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f19, 10(x11)
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x10)
li x17, -1 # SDModel boundary_value: integer boundary operand
srli x15, x17, 24
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x14, x19, x17
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x13, 20
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x19, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f17, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f20, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
slli x19, x15, 58
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 5(x8)
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x17, 12(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f19, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f15, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f19, f14, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctzw x14, x19
li x12, 2415919070
li x14, 1 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x14, x14, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f17, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f20, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.ebreak
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 16(x10)
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhsu x17, x13, x18
fence.tso
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x18, x17, (x11)
li x10, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x15, 7(x10)
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x20, 6(x9)
fli.s f17, nan
csrrs x16, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f20, x17
csrrs x13, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x19, x13
li x17, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x17, x20
fli.d f17, 1.75
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
bclri x15, x15, 14
li x20, -1 # SDModel boundary_value: integer boundary operand
sraw x15, x20, x19
fminm.d f13, f19, f18
csrrs x16, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
sra x16, x13, x13
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f15, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmsub.d f20, f17, f19, f19, rdn
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f19, f15, f19, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
max x20, x18, x13
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f14, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fli.s f14, 1.0
csrrs x13, fflags, x0
c.nop
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x16, x17, x16
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x20, 49
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x14, x16
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x13
csrrs x17, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
and x20, x20, x19
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 6821708757221585373 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 7302669110592129327 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f16, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f15, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.tso
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x14
csrrs x20, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x15, x18, x19
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f18, 4(x12)
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f14, f17, f16, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f18, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x13, x14
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x14, 9(x12)
fence.i
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x13, x16, (x11)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x18, x15, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f16, f13, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence iow, w
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x15, x14, x16
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x20, x19
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x19, x14, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x15, x14, x18
li x20, -1 # SDModel boundary_value: integer boundary operand
ctz x19, x20
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 8(x8)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binvi x19, x17, 50
c.nop
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x14, x13, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f16, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x13, x14, (x12)
li x10, 2415919050
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x16, x14, (x10)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x18, x16
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x19, rup
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f14, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x17, x20
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f17, 16(x9)
csrrs x18, fflags, x0
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x15, 4(x8)
csrrsi x18, instret, 17
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x18, x14, x15
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f18, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x18, x16
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x20, x15, -10
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f15, f14, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f19, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x13, 8(x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f16, f13, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x20, x20, x17
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x16, 10(x9)
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x16, 13(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f15, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x13
csrrs x13, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x13, x14, (x12)
li x9, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 6(x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f19, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x13
csrrs x18, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
minu x20, x17, x15
li x16, -1 # SDModel boundary_value: integer boundary operand
bclr x16, x16, x15
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
ctzw x17, x15
fence.i
csrrci x19, mscratch, 2
c.ebreak
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x16, x17, 15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f14, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
bext x15, x18, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f15, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x20, x18, (x11)
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f13, 15(x12)
csrrs x20, fflags, x0
li x11, 2415919066
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x19, x18, (x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f13, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x15, rne
csrrs x18, fflags, x0
li x9, 2415919036
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x20, x20, (x9)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x15, x13, 29
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f15, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fleq.s x13, f17, f14
csrrs x19, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x19, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f13, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
min x15, x15, x14
li x9, 2415919068
li x17, -1 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x17, x13, (x9)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x13, rdn
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x20, x13, x15
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
ctz x14, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f16, f19, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence iw, orw
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 1(x12)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x20, x19, 6
li x10, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 15(x10)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x14, x15, x19
csrrwi x15, dpc, 0
li x10, 2415919071
li x13, 1 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x13, x15, (x10)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 8(sp)
fence.i
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 0(x11)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x15, x19, x17
li x16, 1 # SDModel boundary_value: integer boundary operand
bexti x16, x16, 14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f13, f16, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
c.addi x16, -26
fence.i
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 2(x10)
csrrs x14, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bext x20, x20, x13
fence.i
fnmsub.s f18, f20, f20, f16, rmm
csrrs x18, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x15, x19, x15
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f20, f19, f13, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f16, f17, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.aq x14, x20, (x11)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 0(x10)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
bext x19, x14, x19
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 14(x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f18, f16, f19, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x20, x16, x20
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x18, 7
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f19, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence w, i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f16, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f20, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
addw x18, x14, x18
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x13, 12(x12)
fence.i
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f15, f20, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x20, x13, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f19, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.s f19, f19, f19
csrrs x17, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x14, x16
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f17, 4(x8)
csrrs x16, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x13, x14, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
addw x16, x14, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f19, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x14, 52
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x13, 1(x9)
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x13, 14(x11)
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x14, x17, x16
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x13, 56
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x20, x19
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 16(x12)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x13, 0 # SDModel boundary_value: integer boundary operand
orc.b x19, x13
fence.i
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x19, x13, 48
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x15, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f17, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x14, x20, (x9)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x20, x16
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x13, -7
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 0(x11)
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x18, x13
li x11, 2415919037
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x13, x17, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x18, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrsi x18, cycle, 4
fli.d f18, 0.375
csrrs x14, fflags, x0
fltq.d x17, f19, f18
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f18, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f17, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f17, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 9(x10)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x19, 1 # SDModel boundary_value: integer boundary operand
add.uw x14, x19, x20
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x16
csrrs x13, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x14, x15, 32
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x16, x18, (x9)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srl x20, x16, x16
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x20, x18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f20, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 12(x10)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x18, x19, x18
lui x13, 610304
fltq.s x16, f19, f19
csrrs x16, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sub x18, x17, x20
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 8(sp)
c.nop
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f16, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x16, -10
li x18, 1 # SDModel boundary_value: integer boundary operand
sra x16, x18, x19
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x17, x15, x19
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x14, x13, 9
li x14, 1 # SDModel boundary_value: integer boundary operand
binv x15, x14, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x20
csrrs x18, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x13, x19, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f14, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f18, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x14, x17, x20
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 8(sp)
li x13, -1 # SDModel boundary_value: integer boundary operand
bexti x19, x13, 61
li x12, 2415919057
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x15, x15, (x12)
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 8(x11)
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 16(x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f17, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x17, rne
csrrs x20, fflags, x0
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f16, 8(x8)
csrrs x18, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x13, 35
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f17, f19, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
add x18, x20, x15
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x14, -24
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
slli x20, x15, 32
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f15, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
sext.h x14, x15
fence.i
li x11, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x17, 3(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
bext x15, x19, x15
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f15, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x20, x18, (x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f18, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
srai x15, x15, 36
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x19, 8(x10)
li x15, 0 # SDModel boundary_value: integer boundary operand
bclri x13, x15, 41
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x13, x17, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2064335100 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f20, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
flt.d x17, f19, f19
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x18, x15, x13
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sllw x15, x19, x20
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x13
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f15, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x14, x17
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x20, 16(sp)
fminm.d f19, f13, f13
csrrs x20, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x20
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x20, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x18, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f20, f14, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x17
csrrs x14, fflags, x0
fminm.s f15, f19, f17
csrrs x17, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x15
csrrs x19, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x13, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f18, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
clz x17, x17
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 13(x10)
li x17, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x17, x17, x17
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x14, x18, (x12)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x17, x14
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x17, x16, x13
li x20, 0 # SDModel boundary_value: integer boundary operand
andi x19, x20, 132
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
addw x20, x15, x20
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x18, dyn
csrrs x20, fflags, x0
fence irw, iow
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x16, x17
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x18, 0(x9)
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x13, rup
csrrs x13, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
or x20, x17, x19
li x9, 2415919055
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x17, x17, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x17, f13, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fleq.d x20, f14, f17
csrrs x20, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
binv x15, x17, x19
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x17, 8(x9)
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x18, 0(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f15, f20, f13, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x13, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
clz x18, x19
fence.i
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 16(sp)
fnmsub.d f16, f15, f15, f16, rne
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 10(x8)
li x17, 0 # SDModel boundary_value: integer boundary operand
subw x18, x17, x16
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x18, x18
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
srl x18, x20, x16
fence iorw, iw
li x10, 2415919066
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x16, x15, (x10)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x16, x13, (x11)
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f15, x18, rdn
csrrs x16, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
fence.i
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x18, 0(sp)
feq.d x15, f20, f20
csrrs x15, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 16(x10)
fsgnj.d f15, f19, f19
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f15, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x15, x15
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sub x20, x19, x19
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x20, x16, x17
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 8(sp)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x14, x19, 1636
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x19, x20, (x8)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x16, -1 # SDModel boundary_value: integer boundary operand
sh1add x16, x16, x17
c.ebreak
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x14, x17
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add.uw x16, x20, x19
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x18, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f17, f20, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f13, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.rl x14, x19, (x10)
fdiv.d f20, f20, f20, rdn
csrrs x15, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x16, x20, 26
fltq.s x18, f19, f20
csrrs x17, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x13, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
lui x20, 483328
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x18, x20, 47
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f15, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f19, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slt x15, x20, x14
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srai x13, 33
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x13, x18, x20
li x10, 2415919062
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x19, x14, (x10)
li x14, 0 # SDModel boundary_value: integer boundary operand
slt x13, x14, x14
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x19
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -5610231067483203300 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4399190052193526196 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f14, f18, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 4(x8)
fleq.s x13, f20, f13
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addi x13, -24
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f18, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919064
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x20, x18, (x9)
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x15, 7(x8)
li x15, 0 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 8(x11)
csrrs x19, fflags, x0
fleq.s x15, f17, f17
csrrs x19, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
add.uw x19, x19, x20
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x18, x19
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x20, x15
fmaxm.s f15, f16, f17
csrrs x15, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x14, x17, (x11)
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 6(x10)
csrrs x14, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x14, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x16, x16, (x9)
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f18, 13(x8)
csrrs x16, fflags, x0
c.lui x19, 0xffff0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x20, 0(sp)
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f13, f20, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
min x14, x13, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x20, 3(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f19, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srlw x19, x13, x16
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x18, x15
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
cpopw x20, x18
c.lui x16, 0xfffe0
li x14, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x14
csrrs x19, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x20, x16, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f13, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.li x17, 29
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f20, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0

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