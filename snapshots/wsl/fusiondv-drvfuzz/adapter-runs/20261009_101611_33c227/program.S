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
li x13, 0x25adb8143a97a38a
li x14, 0x7a878dd89e98807e
li x15, 0x2f0bb35b251a15a9
li x16, 0x71cd6e061c35337d
li x17, 0x6c822e095825549d
li x18, 0x4fea92675f26a3cf
li x19, 0x95e07c638e45444f
li x20, 0x2b897c1c1b53f40a
li x8, 0xbff525925f35d867
fmv.d.x f13, x8
li x8, 0x14637916c1e56383
fmv.d.x f14, x8
li x8, 0x1039a3ffbd9c8793
fmv.d.x f15, x8
li x8, 0x9ca06e4e6e94e57d
fmv.d.x f16, x8
li x8, 0xf06c65e3d9df61dd
fmv.d.x f17, x8
li x8, 0xe75071d388b1993
fmv.d.x f18, x8
li x8, 0x525fa790c8ff06d4
fmv.d.x f19, x8
li x8, 0xd2b28dcec4e30e6d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6ea84a6630c2fa4c
sd x10, 0(x9)
li x10, 0x10fa155a26251792
sd x10, 8(x9)
li x10, 0x21e96f91a15f4155
sd x10, 16(x9)
li x10, 0xa667920aa7451698
sd x10, 24(x9)
li x10, 0x2102ca3cb199910b
sd x10, 32(x9)
li x10, 0x6e64b621c0501896
sd x10, 40(x9)
li x10, 0x967de4dd582a2a78
sd x10, 48(x9)
li x10, 0x3eb5d7046863702f
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
divw x19, x18, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f18, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x13, x14, x13
li x11, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 6(x11)
csrrs x17, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
sraiw x16, x20, 24
fminm.s f16, f14, f14
csrrs x16, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
addw x19, x17, x16
fleq.s x20, f20, f16
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f14, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fle.s x20, f17, f14
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x14, 34
fleq.s x16, f20, f17
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.s x14, f20, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srliw x14, x16, 3
fmin.s f19, f17, f16
csrrs x17, fflags, x0
bext x18, x20, x15
li x8, 2415919061
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x17, x19, (x8)
fence.i
li x8, 2415919040
flw f18, 0(x8)
csrrs x15, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x14, x19, x19
fcvt.s.d f15, f14, dyn
csrrs x19, fflags, x0
c.addi x13, 16
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.rl x14, x13, (x11)
fmaxm.d f14, f13, f19
csrrs x19, fflags, x0
divu x19, x17, x16
li x13, 0 # SDModel boundary_value: integer boundary operand
c.andi x13, 7
c.ebreak
li x12, 2415919036
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x15, x15, (x12)
sh2add.uw x17, x15, x19
add x20, x13, x20
bclr x18, x18, x18
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 8(x9)
fli.d f20, 0.25
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 0(x8)
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -5920656853245952904 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4701069789676270447 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f16, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sll x15, x13, x13
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x20, 8(x10)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x12)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x14, dyn
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
max x16, x15, x17
fence.i
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x19, x17, (x8)
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x14, dyn
csrrs x20, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x17, x16, x20
li x17, 1 # SDModel boundary_value: integer boundary operand
mul x17, x17, x18
fence.i
li x11, 2415919063
amoor.d.aq x13, x20, (x11)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sllw x20, x15, x17
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f16, f14, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919048
amoxor.w.rl x14, x15, (x8)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x19, x17, x17
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x14
csrrs x15, fflags, x0
li x10, 2415919051
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x14, x14, (x10)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x14, x15
max x15, x20, x16
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 0(x8)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x17, x13, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f18, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x16, x19, (x9)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f20, f14, f18, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x14, 41
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 16(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f20, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f13, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f20, x15, rne
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f18, f15, f19, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x14, 16(x12)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x14, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f15, f18, f14, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919033
li x16, 1 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x16, x13, (x10)
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x15, x13, x20
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sub x19, x16, x17
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x19, x17, x19
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x13, 0(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f20, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x18, 20
fence.i
fli.d f15, 4.0
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
remu x16, x20, x20
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x17, x18, -1534
fence.i
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x15, x16, 39
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 4(x9)
li x20, 0 # SDModel boundary_value: integer boundary operand
ctz x16, x20
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x15, x13, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f19, f15, f14, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x19, rne
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x15, x18, (x11)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.rl x14, x18, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fli.s f13, 65536.0
csrrs x19, fflags, x0
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x19, x19
fence o, iorw
fleq.s x19, f20, f20
csrrs x19, fflags, x0
fmsub.s f17, f13, f18, f16, rdn
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919050
fld f20, 2(x10)
csrrs x17, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x13, x20, (x12)
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 9(x12)
fcvt.lu.d x13, f17, rmm
csrrs x13, fflags, x0
li x9, 2415919046
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x15, x14, (x9)
li x17, 0 # SDModel boundary_value: integer boundary operand
binv x16, x17, x18
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srliw x19, x16, 29
ori x18, x14, -1386
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x20, x13, 45
fcvt.d.lu f13, x14, rtz
csrrs x16, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
sllw x16, x17, x14
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x13, x17, x17
fmaxm.s f13, f13, f16
csrrs x16, fflags, x0
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x17, 10(x9)
li x14, -1 # SDModel boundary_value: integer boundary operand
sraiw x15, x14, 27
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 0(x10)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x16, x15, (x9)
li x17, 0 # SDModel boundary_value: integer boundary operand
binvi x14, x17, 40
fleq.d x20, f16, f13
csrrs x19, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x17, x15
li x19, 1 # SDModel boundary_value: integer boundary operand
mulh x19, x19, x13
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x15, 15
fround.d f19, f19, rne
csrrs x20, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x18, dyn
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f20, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
bclr x17, x17, x16
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x18, x15, -1912
sllw x14, x15, x15
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clzw x14, x17
li x12, 2415919062
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x15, x15, (x12)
sext.b x17, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f17, f20, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
froundnx.d f19, f14, rmm
csrrs x15, fflags, x0
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f19, 5(x11)
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f18, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
sraw x19, x14, x13
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x16, x13, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x19, f14, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fnmadd.s f13, f19, f19, f13, rmm
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f15, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
fltq.d x17, f18, f16
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x14, x16, (x9)
fmaxm.d f16, f14, f20
csrrs x20, fflags, x0
fsgnj.d f18, f14, f14
csrrs x16, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x18, x14, x13
li x18, 1 # SDModel boundary_value: integer boundary operand
sext.h x14, x18
li x18, -1 # SDModel boundary_value: integer boundary operand
bext x18, x18, x13
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x16, x17, (x12)
fence iow, ir
fmsub.d f18, f16, f16, f15, rtz
csrrs x20, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x18, x14
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
bext x16, x19, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sh3add.uw x15, x16, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f13, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fnmadd.s f19, f19, f19, f14, dyn
csrrs x19, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x13, x15, 1700
fsgnjx.s f17, f13, f19
csrrs x15, fflags, x0
fltq.d x15, f19, f14
csrrs x13, fflags, x0
fcvt.s.l f16, x20, rtz
csrrs x19, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mul x15, x13, x16
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x12)
fence.i
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x20, x17, 6
fence.i
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clzw x19, x13
flt.d x19, f19, f20
csrrs x20, fflags, x0
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x19, x16
fcvt.s.w f16, x19, rup
csrrs x16, fflags, x0
fltq.s x18, f14, f18
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f14, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
div x13, x17, x19
li x12, 2415919053
amoor.w.aqrl x13, x15, (x12)
sh1add x19, x20, x19
fence.i
sll x15, x20, x14
c.xor x13, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 435944365360254359 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -2633046784491168348 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f17, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
bset x20, x17, x18
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x16, x18, 1244
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x20, x15, x20
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remw x13, x17, x18
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x14, x15, 63
li x14, -1 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x12, 2415919047
amoor.d.rl x20, x15, (x12)
lui x14, 782336
li x11, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x16, 1(x11)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x15, x15, x15
fence.tso
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x13, rtz
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x15, f20, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x17, 14(x11)
sub x14, x15, x18
c.nop
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
fence.i
fcvt.l.s x20, f19, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f15, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x17, x15
fsgnjx.d f14, f19, f16
csrrs x19, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x13, 13
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x20, x20, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 23649809999062472 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f13, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fleq.d x13, f14, f20
csrrs x17, fflags, x0
c.li x20, 31
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x18, 0(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f17, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919045
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x16, x15, (x11)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x16, x18, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f13, f19, f13, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x19, x16
divw x20, x13, x20
li x20, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x18, x20, x13
li x9, 2415919067
amoxor.d.rl x15, x18, (x9)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f15, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrsi x15, dcsr, 20
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x19, x18, 626
li x2, 2415919072
c.ldsp x13, 0(sp)
li x10, 2415919046
sw x20, 9(x10)
bclr x20, x14, x16
li x18, -1 # SDModel boundary_value: integer boundary operand
sltiu x19, x18, 772
fence.i
li x11, 2415919058
amoadd.d.aqrl x17, x20, (x11)
c.srli x14, 61
xori x20, x18, 407
li x18, 91
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
csrrs x13, fcsr, x18
li x13, -1 # SDModel boundary_value: integer boundary operand
ori x20, x13, 1387
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrci x13, mtval2, 8
fcvt.d.s f19, f19
csrrs x15, fflags, x0
li x9, 2415919047
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x17, x18, (x9)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x15, x19, 40
li x13, 1 # SDModel boundary_value: integer boundary operand
slti x16, x13, -1679
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f19, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.slli x17, 49
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x13, x15, 2
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 10(x8)
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.d x13, f13, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
maxu x15, x19, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
addw x15, x15, x20
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x19, x16
li x13, 1 # SDModel boundary_value: integer boundary operand
sllw x14, x13, x13
li x19, 0 # SDModel boundary_value: integer boundary operand
c.addi x19, -16
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 6(x10)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x18, x17, 47
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
xori x18, x18, -205
fleq.s x15, f16, f19
csrrs x14, fflags, x0
li x12, 2415919059
lbu x16, 5(x12)
li x16, -1 # SDModel boundary_value: integer boundary operand
addi x19, x16, 1030
fcvt.d.s f19, f19
csrrs x14, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
xori x18, x18, 1411
li x8, 2415919038
lbu x14, 11(x8)
li x20, 0 # SDModel boundary_value: integer boundary operand
addw x19, x20, x16
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x17, x19, x19
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x13, 52
li x10, 2415919033
fsd f13, 6(x10)
csrrs x17, fflags, x0
li x8, 2415919057
amoswap.d.aq x19, x13, (x8)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x13, x17, (x10)
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addiw x15, 24
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x15, x13, 49
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x17, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f18, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x13
csrrs x17, fflags, x0
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f16, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919037
sw x14, 8(x9)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x20, x19
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x19, x18, (x8)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x16, x16, (x8)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x18, x14, x19
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x16, 5
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x18, dyn
csrrs x20, fflags, x0
binv x14, x18, x13
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x20, 15(x8)
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 14(x8)
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f18, f13, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
maxu x13, x14, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
zext.h x19, x19
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x14, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x19, x13
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x17, 12(sp)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x15, 21
li x19, -1 # SDModel boundary_value: integer boundary operand
ctzw x14, x19
sra x14, x17, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -6961036796294372075 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f13, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f14, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.tso
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f13, f16, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
min x14, x13, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f19, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919033
amoor.d x13, x17, (x8)
add x15, x14, x16
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.add x16, x17
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x13, 11
c.ebreak
fround.s f18, f19, rdn
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f18, f20, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fsub.d f16, f14, f13, dyn
csrrs x16, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
bclr x17, x20, x13
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x17, 14(x11)
fence iow, or
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x14, x20, x19
li x19, 6542559615411915977
csrrs x13, dscratch1, x19
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x14, x14, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x19, 28
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x15, x17, x20
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x13, x13, x13
li x8, 2415919070
lbu x15, 14(x8)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x13, x17, (x10)
flt.d x13, f15, f15
csrrs x17, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x20, 0(sp)
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x20, x16, 55
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
slli x17, x17, 39
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 7(x12)
csrrs x17, fflags, x0
feq.s x18, f17, f17
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f15, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fround.s f20, f15, rne
csrrs x19, fflags, x0
csrrci x13, mtval2, 10
addw x19, x20, x14
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x19, dyn
csrrs x13, fflags, x0
c.li x15, 23
c.ebreak
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
srai x14, x13, 51
xor x13, x16, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f13, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x17, x15, x19
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 10(x8)
csrrs x20, fflags, x0
cpop x20, x19
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x14, x13
fli.s f14, 256.0
csrrs x15, fflags, x0
fence.i
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f19, x20
csrrs x16, fflags, x0
fminm.d f16, f19, f14
csrrs x16, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.rl x14, x18, (x8)
slt x16, x17, x19
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x13, x14, x15
srli x16, x18, 6
li x12, 2415919066
c.lw x14, 12(x12)
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divu x18, x13, x17
fsgnjn.d f14, f13, f17
csrrs x13, fflags, x0
li x10, 2415919033
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x13, x18, (x10)
fmaxm.s f13, f16, f18
csrrs x13, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x14, x20, 7
fence ow, i
c.srai x15, 61
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f13, f18, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
remw x18, x13, x19
fminm.d f15, f19, f18
csrrs x17, fflags, x0
fmaxm.d f14, f18, f20
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1737406482 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2817123285 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f13, f19, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f20, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
lui x13, 245760
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
sra x18, x16, x17
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x18, rtz
csrrs x19, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x19
csrrs x17, fflags, x0
li x12, 2415919063
fld f20, 11(x12)
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f19, f17, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x20
csrrs x16, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
minu x14, x20, x18
li x10, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x14, 10(x10)
li x8, 2415919067
lw x20, 7(x8)
li x16, -1 # SDModel boundary_value: integer boundary operand
mulhu x13, x16, x20
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 8(x8)
c.addiw x13, -19
li x14, -1 # SDModel boundary_value: integer boundary operand
slli x19, x14, 54
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x14, x14, 44
fdiv.s f16, f18, f20, rdn
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclr x17, x13, x15
fcvt.s.w f20, x15, rtz
csrrs x13, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x20, x18
fli.d f15, 1.0
csrrs x17, fflags, x0
mulhu x19, x15, x15
fmul.d f19, f15, f15, rmm
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f14, f16, f14, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
fcvt.d.lu f16, x14, dyn
csrrs x20, fflags, x0
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 5(x8)
xor x19, x16, x17
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
maxu x17, x14, x15
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x16, x19
fmax.s f17, f13, f18
csrrs x13, fflags, x0
fence io, io
fsgnj.d f13, f19, f19
csrrs x20, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x14
csrrs x13, fflags, x0
fence irw, iw
sh1add.uw x16, x14, x17
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x15, x13, x16
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x13, x17, 887
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 12(x12)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f15, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fltq.d x19, f14, f14
csrrs x19, fflags, x0
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x15, x15
c.nop
li x12, 2415919037
fsw f16, 2(x12)
csrrs x14, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x17, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f13, f13, f15, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.aq x18, x13, (x11)
fmaxm.s f13, f17, f13
csrrs x14, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
xori x18, x15, -491
li x19, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x19, x18
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x14, x14
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x17, x19, x18
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x13, x16
li x17, 1 # SDModel boundary_value: integer boundary operand
sraw x15, x17, x13
li x16, 1 # SDModel boundary_value: integer boundary operand
slli x16, x16, 4
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f14, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x13, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f16, f13, f20, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919035
amomaxu.w x19, x20, (x10)
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x14, 8(sp)
fleq.d x19, f16, f16
csrrs x19, fflags, x0
fence.i
mulh x16, x14, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f19, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x17, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
fcvt.d.l f13, x18, dyn
csrrs x14, fflags, x0
fmsub.d f18, f15, f14, f16, rup
csrrs x13, fflags, x0
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 4(x8)
fsub.d f20, f15, f20, rtz
csrrs x20, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x16, rup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli.uw x19, x15, 40
slli.uw x13, x17, 2
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x19, x15
li x17, 0 # SDModel boundary_value: integer boundary operand
mulw x20, x17, x13
li x15, 0 # SDModel boundary_value: integer boundary operand
bext x15, x15, x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f17, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence r, ow
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f15, f19, f14, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x15
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f20, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.s f16, f14, f18
csrrs x17, fflags, x0
c.nop
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x18, x15
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x18, x15
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
rem x15, x18, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f17, f13, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x17, x15, x14
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f13, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
sllw x20, x17, x20
froundnx.d f19, f18, rdn
csrrs x15, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 16(x11)
fsgnjn.d f19, f18, f18
csrrs x20, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x20, x16, 58
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
max x18, x19, x15
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x17, 7(x12)
li x12, 2415919053
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x17, x16, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x15, x17, (x9)
c.and x13, x13
fli.s f18, 2.5
csrrs x13, fflags, x0
rem x13, x14, x14
fence.i
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x18, x18, (x8)
fli.d f15, 16.0
csrrs x17, fflags, x0
li x10, 2415919052
sb x19, 0(x10)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srli x15, x19, 35
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x20, rne
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f13, f17, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919046
amoxor.d.rl x18, x16, (x11)
li x2, 2415919045
c.swsp x13, 0(sp)
fminm.d f16, f16, f14
csrrs x13, fflags, x0
li x2, 2415919033
c.lwsp x14, 8(sp)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x17, x14
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f16, f13, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
sext.b x14, x19
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x19, x16
li x12, 2415919066
amoswap.w.rl x13, x17, (x12)
fcvt.d.l f17, x20, rtz
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f15, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
clz x19, x20
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x13
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f14, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919065
li x17, -1 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x17, x17, (x10)
sra x16, x13, x17
fence i, iw
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sub x14, x15, x18
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x20, 14(x8)
li x15, -1 # SDModel boundary_value: integer boundary operand
sra x18, x15, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f18, f19, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
sh1add.uw x20, x13, x15
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addi x14, 13
li x2, 0 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.rl x16, x13, (x9)
feq.s x17, f20, f16
csrrs x15, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
c.addiw x20, -24
fdiv.d f19, f14, f13, rne
csrrs x16, fflags, x0
fence.i
li x11, 2415919036
amomaxu.w x15, x14, (x11)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x20, x17, (x9)
c.lui x17, 0x15
li x16, 1 # SDModel boundary_value: integer boundary operand
mul x16, x16, x15
c.mv x14, x20
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x18, x18, 14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
min x18, x13, x19
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x19, 11(x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x18, rup
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f15, f17, f20, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f17, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x14
csrrs x20, fflags, x0
fcvtmod.w.d x15, f15, rtz
csrrs x14, fflags, x0
li x11, 2415919032 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 1(x11)
csrrs x17, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x15, x16
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x18, x17
fsgnj.s f18, f19, f19
csrrs x15, fflags, x0
slt x17, x15, x16
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x14, 1(x12)
srlw x13, x20, x14
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 8(sp)
fence.i
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
andi x19, x13, 809
li x8, 2415919032
amomax.w.rl x18, x17, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f13, f18, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f15, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.addi16sp sp, 16
xor x17, x20, x14
li x17, 1 # SDModel boundary_value: integer boundary operand
or x14, x17, x17
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x15, rtz
csrrs x16, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
lui x16, 53248
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x19, dyn
csrrs x13, fflags, x0
xori x19, x14, 1623
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x13, 41
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x17, 8(sp)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1782565052 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 409181762 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f14, f15, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
c.addi x17, -17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f17, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f14, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence rw, iw
li x19, 1 # SDModel boundary_value: integer boundary operand
sext.h x18, x19
fmin.d f15, f13, f13
csrrs x16, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x18, x19
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binv x15, x18, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f16, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f13, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.subw x15, x13
li x9, 2415919040
flw f17, 14(x9)
csrrs x15, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
sub x15, x15, x20
fence io, orw
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f17, f20, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 16(sp)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 13(x9)
csrrs x14, fflags, x0
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 10(x11)
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.rl x19, x13, (x12)
fmsub.s f19, f13, f19, f13, rmm
csrrs x14, fflags, x0
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 8(x12)
c.sub x14, x15
fsgnjx.s f15, f15, f16
csrrs x15, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
srlw x16, x19, x13
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x16, x17, x14
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x18, rtz
csrrs x20, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
clz x15, x13
li x12, 2415919071
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x14, x16, (x12)
li x19, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x19, rmm
csrrs x20, fflags, x0
li x15, 1107304012
li x15, 1 # SDModel boundary_value: integer boundary operand
csrrc x18, dcsr, x15
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x18, 15(x12)
fence iw, ior
li x8, 2415919044
amoand.d.rl x18, x19, (x8)
fence.i
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x18, x18, 50
c.sub x13, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f19, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.srai x14, 34
li x14, -1 # SDModel boundary_value: integer boundary operand
ctzw x18, x14
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f20, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
srliw x13, x13, 29
xor x14, x14, x20
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 7(x8)
li x15, 0 # SDModel boundary_value: integer boundary operand
bexti x18, x15, 53
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.rl x16, x15, (x11)
li x13, 0 # SDModel boundary_value: integer boundary operand
sext.b x13, x13
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x14, x20, (x10)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f16, f13, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f14, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
sllw x17, x20, x20
fsgnj.s f15, f19, f19
csrrs x13, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x15, x18, (x12)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
min x18, x13, x20
fnmsub.d f18, f16, f13, f13, dyn
csrrs x14, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x17, dyn
csrrs x18, fflags, x0
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 14(x8)
li x9, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 13(x9)
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x13, x14, (x9)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x18, x20, 1293
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
min x17, x13, x20
li x9, 2415919045
lbu x16, 11(x9)
slti x20, x13, 73
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mulhu x13, x13, x18
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f18, 2(x10)
csrrs x14, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x16, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f13, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x19, 14(x10)
li x8, 2415919059
amoor.w.aq x15, x20, (x8)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
rem x16, x18, x19
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x16, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.w.s x20, f20, rmm
csrrs x13, fflags, x0
fence.i
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binvi x16, x17, 34
rem x13, x19, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
div x17, x15, x13
li x20, 992111801541200419
li x20, -1 # SDModel boundary_value: integer boundary operand
csrrw x14, dscratch1, x20
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x17, 8(sp)
li x18, 1 # SDModel boundary_value: integer boundary operand
sh3add x15, x18, x15
add.uw x19, x19, x20
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x14
csrrs x17, fflags, x0
fmv.x.w x19, f14
csrrs x18, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x16, 0 # SDModel boundary_value: integer boundary operand
addiw x19, x16, -626
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srl x15, x18, x17
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add.uw x14, x15, x19
fcvt.s.w f15, x19, dyn
csrrs x19, fflags, x0
fcvt.lu.d x13, f15, rmm
csrrs x14, fflags, x0
li x11, 2415919059
lhu x14, 13(x11)
li x16, 1 # SDModel boundary_value: integer boundary operand
sra x16, x16, x20
fsgnjn.d f19, f16, f19
csrrs x15, fflags, x0
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f15, 7(x8)
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x15, x14, 902
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x15, x17, 10
sltiu x17, x20, 1138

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