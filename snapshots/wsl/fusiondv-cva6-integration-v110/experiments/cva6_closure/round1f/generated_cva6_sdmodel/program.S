    .section .text
    .globl   _start

_start:
    la       t0, trap_handler
    csrw     mtvec, t0

    csrr     t0, mstatus
    li       t1, 0x00003000         # enable FPU (FS = 0b11)
    or       t0, t0, t1
    csrw     mstatus, t0
    csrw     fcsr, x0               # clear floating-point status

    j        user_code

user_code:
li x13, 0xcdd9a86cca731e87
li x14, 0x46a8aad1fe85d164
li x15, 0x29436c5cc5d5ad3b
li x16, 0x215374d66f7a2bee
li x17, 0x346c7d173fbf0fd4
li x18, 0x7552fd0aeb27e2a2
li x19, 0xa7c79c408507bcc6
li x20, 0xe811fe7a4fcd3e77
li x8, 0xc701dc47085c5ea9
fmv.d.x f13, x8
li x8, 0xb22ad57786c5f2a4
fmv.d.x f14, x8
li x8, 0x8e0d12c246296091
fmv.d.x f15, x8
li x8, 0x4293c255a31d5e1b
fmv.d.x f16, x8
li x8, 0xba3b4da6ca2d0e33
fmv.d.x f17, x8
li x8, 0xb9ff8ca0bf1bbabe
fmv.d.x f18, x8
li x8, 0xdf6a95abce62a8c4
fmv.d.x f19, x8
li x8, 0xab3b011268f3b9ca
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5559f719fee99660
sd x10, 0(x9)
li x10, 0x15fc9fb0627b4760
sd x10, 8(x9)
li x10, 0x71d0c37764cee4aa
sd x10, 16(x9)
li x10, 0x6891c58bd7377533
sd x10, 24(x9)
li x10, 0xa536214dbadfbebe
sd x10, 32(x9)
li x10, 0x77474f2a9ec05282
sd x10, 40(x9)
li x10, 0x5205156793f4b425
sd x10, 48(x9)
li x10, 0x7d3cb14f99aa42b0
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
subw x15, x13, x17
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
hsv.h x17, 0(x12)
li x13, 0 # SDModel boundary_value: integer boundary operand
aes64esm x15, x13, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x19
csrrs x18, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
aes64dsm x15, x20, x20
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w x14, x16, (x8)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
roriw x13, x15, 14
fmadd.d f20, f19, f19, f14, dyn
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x14, x17, (x11)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
aes64ks1i x16, x17, 3
fence irw, ior
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
hlv.hu x17, 0(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
clmulr x20, x13, x16
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x17, rmm
csrrs x20, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
aes64esm x17, x20, x20
li x8, 31745 # Pseudo instruction for data-sensitive setup
fmv.h.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.h.d f14, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x16, x18
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x17, x19, x18
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
aes64ks1i x19, x13, 2
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f18, f13, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
binvi x13, x20, 2
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x17, x13, 46
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f13, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
packw x19, x20, x16
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x18, x13
li x12, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 5(x12)
li x15, 0 # SDModel boundary_value: integer boundary operand
xperm4 x16, x15, x15
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 16(x11)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add.uw x16, x15, x16
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clmulr x20, x15, x14
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
aes64dsm x19, x19, x15
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sext.h x13, x18
fli.h f20, 0x1.0p-15
csrrs x14, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x13, x13, (x8)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x14, 12
fmadd.d f13, f15, f16, f16, rdn
csrrs x15, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x18, x15, x18
li x8, 32256 # Pseudo instruction for data-sensitive setup
fmv.h.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.h x13, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sha512sum1 x16, x14
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
xperm4 x14, x17, x20
li x14, 1 # SDModel boundary_value: integer boundary operand
c.or x15, x14
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x18, x19, 166
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divu x17, x14, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
sub x18, x18, x14
li x18, -1 # SDModel boundary_value: integer boundary operand
packw x18, x18, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f17, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x18, x17, (x10)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
and x18, x19, x15
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 8(sp)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x14, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f14, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
fleq.s x20, f20, f14
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
packw x15, x14, x15
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 13(x11)
csrrs x16, fflags, x0
fence.tso
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 16(sp)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xperm4 x16, x18, x20
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x13, x18
li x8, 31745 # Pseudo instruction for data-sensitive setup
fmv.h.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnj.h f14, f13, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f19, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x16, 8(sp)
lui x13, 335872
c.li x18, 19
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
aes64esm x19, x13, x13
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
xori x14, x18, 305
li x16, 1 # SDModel boundary_value: integer boundary operand
or x16, x16, x17
li x8, 32256 # Pseudo instruction for data-sensitive setup
fmv.h.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.h f16, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
hlv.w x15, 0(x11)
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
flh f20, 14(x8)
csrrs x13, fflags, x0
fence.i
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.s f13, f18, f16, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.fsdsp f17, 16(sp)
csrrs x14, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.b x15, x13
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.fsdsp f13, 8(sp)
csrrs x20, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
slliw x18, x18, 27
fminm.s f19, f14, f20
csrrs x19, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
srai x17, x20, 43
csrrwi x13, fcsr, 13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x15, x15, (x8)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
packw x13, x14, x16
li x15, -7299690683422378064
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrs x16, dpc, x15
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
c.lhu x13, 0(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f16, f14 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
bclr x20, x17, x18
fadd.h f16, f13, f13, dyn
csrrs x19, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x20, x19
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.h.l f14, x20, rup
csrrs x19, fflags, x0
fltq.s x14, f20, f14
csrrs x19, fflags, x0
li x11, 2415919042
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x13, x16, (x11)
li x20, 1 # SDModel boundary_value: integer boundary operand
sha256sum0 x18, x20
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x19, x20, (x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f17, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
bset x15, x17, x16
li x16, 1 # SDModel boundary_value: integer boundary operand
aes64dsm x13, x16, x19
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.h.l f16, x15, dyn
csrrs x16, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.fsd f15, 16(x10)
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
hsv.w x15, 0(x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f19, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f13, 9(x8)
csrrs x16, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sra x20, x15, x17
fence r, iow
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
clmulr x14, x18, x20
li x16, 0 # SDModel boundary_value: integer boundary operand
max x13, x16, x14
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
czero.eqz x20, x19, x14
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 3(x10)
csrrs x14, fflags, x0
fence ior, rw
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
rori x14, x19, 0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x17, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f13, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fli.h f14, 2.5
csrrs x19, fflags, x0
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x19, 15(x8)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x14, 27
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
roriw x14, x16, 6
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f17, f14, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
clmulr x16, x13, x13
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x19, x16, x16
li x17, -1 # SDModel boundary_value: integer boundary operand
clmulr x16, x17, x18
li x18, 0 # SDModel boundary_value: integer boundary operand
clmulr x13, x18, x15
li x20, -1 # SDModel boundary_value: integer boundary operand
aes64es x14, x20, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f17, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.mul x13, x15
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
addw x13, x16, x13
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mul x14, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f20, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x13, x15
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x14, x15
li x11, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 4(x11)
csrrs x20, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
aes64es x17, x20, x20
li x20, -1 # SDModel boundary_value: integer boundary operand
fcvt.h.lu f16, x20, rtz
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f18, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x19
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
hlv.hu x16, 0(x12)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x18, dyn
csrrs x17, fflags, x0
li x8, 32256 # Pseudo instruction for data-sensitive setup
fmv.h.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.h f17, f16, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f15, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.h.l f16, x19, rtz
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
bset x14, x15, x15
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
hlv.hu x16, 0(x8)
li x8, 31745 # Pseudo instruction for data-sensitive setup
fmv.h.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.h.d f17, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
sraiw x17, x20, 19
li x18, -1 # SDModel boundary_value: integer boundary operand
c.add x15, x18
li x18, 1 # SDModel boundary_value: integer boundary operand
xperm4 x15, x18, x19
li x8, 31745 # Pseudo instruction for data-sensitive setup
fmv.h.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.h f19, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f18, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xperm4 x17, x19, x19
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.zext.b x14
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x15, x18, (x12)
li x18, -1 # SDModel boundary_value: integer boundary operand
xor x14, x18, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f13, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
hsv.h x15, 0(x12)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
czero.nez x17, x19, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f20, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x17, x20, (x8)
fence.i
li x20, 0 # SDModel boundary_value: integer boundary operand
roriw x13, x20, 19
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.rl x19, x20, (x12)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clmulr x17, x16, x15
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x17, x14
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 20224 # Pseudo instruction for data-sensitive setup
fmv.h.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4063 # Pseudo instruction for data-sensitive setup
fmv.h.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.h f19, f15, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f18, x16, rtz
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 32768 # Pseudo instruction for data-sensitive setup
fmv.h.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.h.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.h f13, f19, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fltq.d x14, f14, f17
csrrs x13, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f18, f15, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
rori x18, x15, 55
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bseti x15, x17, 3
c.li x20, -17
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x16, x20
li x20, -1 # SDModel boundary_value: integer boundary operand
bclr x15, x20, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x14, f18, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f17, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f20, x14, rtz
csrrs x19, fflags, x0
li x11, 2415919045
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x13, x14, (x11)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x13, x15, x19
li x8, 31745 # Pseudo instruction for data-sensitive setup
fmv.h.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.h x17, f18, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
ctzw x18, x13
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f13, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binv x14, x20, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f16, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
aes64im x17, x16
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f16, f13, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binv x14, x18, x13
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x14, x18, 28
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
max x16, x19, x19
li x10, 2415919071
li x16, 0 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x16, x13, (x10)
li x8, 32256 # Pseudo instruction for data-sensitive setup
fmv.h.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.h x18, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
slli x15, x15, 18
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
hlvx.wu x13, 0(x12)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clmulr x17, x17, x13
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x14, x19, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 10(x12)
csrrs x16, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
xperm4 x13, x15, x19
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
aes64ks1i x19, x15, 3
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x13, rdn
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f14, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xperm8 x15, x20, x13
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
aes64ds x16, x20, x16
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sha512sum1 x14, x17
li x13, 0 # SDModel boundary_value: integer boundary operand
bexti x19, x13, 37
li x19, 0 # SDModel boundary_value: integer boundary operand
c.slli x19, 58
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
c.nop
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x14, x19, x13
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x19, 21
li x8, 32256 # Pseudo instruction for data-sensitive setup
fmv.h.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.h f19, f19, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f20, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x19
csrrs x16, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
mulh x15, x20, x18
li x16, 0 # SDModel boundary_value: integer boundary operand
fmv.h.x f17, x16
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f17, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x15, rtz
csrrs x16, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x13, 16(x12)
csrrci x15, mtval, 25
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.rl x15, x15, (x8)
fli.s f18, 3.0
csrrs x18, fflags, x0
fsgnjn.h f13, f13, f13
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f17, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x18, x19
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
c.lhu x14, 0(x11)
li x17, -1 # SDModel boundary_value: integer boundary operand
orn x15, x17, x16
li x8, 32256 # Pseudo instruction for data-sensitive setup
fmv.h.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.h.s f13, f19, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x18, x13, x14
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addiw x17, 25
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 0(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f20, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sha256sig1 x17, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919047
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x16, x13, (x12)
li x19, 0 # SDModel boundary_value: integer boundary operand
xperm8 x16, x19, x15
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
aes64ds x17, x14, x14
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.fldsp f19, 16(sp)
csrrs x18, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
czero.nez x13, x19, x18
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x20, x14, (x10)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.not x15
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 16(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
c.lhu x15, 0(x8)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.zext.h x14
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
c.lbu x13, 0(x11)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x17, x18, x17
li x8, 32256 # Pseudo instruction for data-sensitive setup
fmv.h.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.h x20, f18, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 31745 # Pseudo instruction for data-sensitive setup
fmv.h.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.h f15, f16, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x19, x16
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
hlvx.wu x18, 0(x11)
li x8, 32256 # Pseudo instruction for data-sensitive setup
fmv.h.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.h x14, f17, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
hlv.d x16, 0(x10)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add.uw x20, x19, x18
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
czero.nez x14, x16, x13
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x20, x18, 490
fadd.h f19, f14, f14, rmm
csrrs x19, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x14, x18, 50
li x14, -1 # SDModel boundary_value: integer boundary operand
max x15, x14, x15
li x13, -1 # SDModel boundary_value: integer boundary operand
xperm4 x18, x13, x14
li x10, 2415919044
li x14, 0 # SDModel boundary_value: integer boundary operand
amoswap.w.aqrl x14, x18, (x10)
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
aes64es x14, x20, x16
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x18, x20, (x12)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x13, x15
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x20, x20, 14
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 4(x10)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x20, x16, (x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 32768 # Pseudo instruction for data-sensitive setup
fmv.h.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.h.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.h x18, f18, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 8(x8)
li x11, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x19, 14(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f14, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
czero.eqz x18, x14, x13
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x18, x18, 251
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
aes64esm x17, x15, x19
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x17, x16
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clmulr x19, x15, x17
fence.i
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 32768 # Pseudo instruction for data-sensitive setup
fmv.h.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.h.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.h f19, f18, f14, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x15, x18, x18
li x13, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x13, x15
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpopw x15, x20
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
aes64es x16, x13, x19
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x20, x20, 1515
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x19, x14
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x14, x20, x20
li x8, 32256 # Pseudo instruction for data-sensitive setup
fmv.h.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.h x16, f16, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.srai x14, 60
fence io, w
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
hlv.h x17, 0(x8)
li x8, 32256 # Pseudo instruction for data-sensitive setup
fmv.h.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.h f20, f18, f20, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x16, x20, (x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f16, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
c.lhu x13, 0(x10)
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
c.lbu x15, 3(x10)
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 8(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f14, f20, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
srl x17, x17, x19
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
cpopw x15, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f15, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x17, x19, 20
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f17, 4(x10)
csrrs x14, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
c.sh x13, 0(x12)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
hsv.b x18, 0(x8)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x16, x18, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 32768 # Pseudo instruction for data-sensitive setup
fmv.h.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.h.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.h f15, f17, f20, f15, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.fldsp f14, 8(sp)
csrrs x19, fflags, x0
li x12, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 15(x12)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x16, x20, x18
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x20, rne
csrrs x16, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x19, rtz
csrrs x13, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
clz x19, x20
c.li x19, 4
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x16, x14, x19
fminm.h f19, f20, f18
csrrs x13, fflags, x0
li x8, 31745 # Pseudo instruction for data-sensitive setup
fmv.h.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.h f19, f13, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
slt x13, x15, x14
li x20, -1 # SDModel boundary_value: integer boundary operand
aes64es x18, x20, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f18, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.lui x15, 0xfffe0
li x14, 1 # SDModel boundary_value: integer boundary operand
slti x15, x14, 743
csrrwi x18, mtval2, 31
li x15, -1 # SDModel boundary_value: integer boundary operand
c.zext.b x15
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sha256sig1 x15, x16
li x8, 32256 # Pseudo instruction for data-sensitive setup
fmv.h.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.h x14, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.lui x19, 0xffff1
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f18, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrsi x20, fcsr, 0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clmulr x20, x17, x13
li x8, 31745 # Pseudo instruction for data-sensitive setup
fmv.h.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.h x16, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sha256sum0 x15, x20
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
aes64ks2 x14, x14, x15
li x8, 31745 # Pseudo instruction for data-sensitive setup
fmv.h.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.h f13, f16, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
aes64esm x15, x20, x20
li x8, 32256 # Pseudo instruction for data-sensitive setup
fmv.h.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.h f16, f18, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
li x13, 1 # SDModel boundary_value: integer boundary operand
c.zext.h x13
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
hlv.d x14, 0(x9)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
aes64ds x16, x13, x17
fence io, ow
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
aes64ks1i x15, x15, 4
c.nop
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 14(x12)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xperm8 x16, x15, x14
li x13, -1 # SDModel boundary_value: integer boundary operand
pack x19, x13, x19
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f13, 5(x11)
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mul x13, x14
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.fldsp f20, 16(sp)
csrrs x13, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x19, x20, 58
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x20, x18
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x14, x15
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x17, x17, x19
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clmul x15, x13, x18
li x14, -1 # SDModel boundary_value: integer boundary operand
c.sext.b x14
li x20, -1 # SDModel boundary_value: integer boundary operand
packw x13, x20, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 32768 # Pseudo instruction for data-sensitive setup
fmv.h.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.h.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.h f17, f14, f16, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
maxu x14, x15, x13
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.fldsp f18, 0(sp)
csrrs x15, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
czero.nez x20, x18, x17
li x8, 31745 # Pseudo instruction for data-sensitive setup
fmv.h.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.h f17, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x16, dyn
csrrs x15, fflags, x0
fmul.s f16, f14, f14, dyn
csrrs x18, fflags, x0
fli.s f17, 0.75
csrrs x15, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
czero.eqz x20, x15, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f13, f15, f17, f19, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f17, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
aes64es x14, x17, x17
li x8, 32256 # Pseudo instruction for data-sensitive setup
fmv.h.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.h f14, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
clmulr x15, x20, x15
li x8, 31745 # Pseudo instruction for data-sensitive setup
fmv.h.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.h x17, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clmulr x16, x18, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f20, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f20, f13, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x13, x17, x16
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f16, 15(x10)
csrrs x14, fflags, x0
li x8, 31745 # Pseudo instruction for data-sensitive setup
fmv.h.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.h x19, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f17, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.lui x19, 0x17
fltq.d x14, f19, f16
csrrs x19, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
minu x18, x18, x13
li x16, 1 # SDModel boundary_value: integer boundary operand
andn x20, x16, x16
fmaxm.h f18, f17, f19
csrrs x16, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
rol x18, x19, x17
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 0(sp)
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x18, 2(x10)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x16, x14, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f17, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sha256sum1 x13, x20
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.zext.h x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f18, 15(x11)
csrrs x14, fflags, x0
li x8, 32256 # Pseudo instruction for data-sensitive setup
fmv.h.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.h f13, f15, f19, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919057
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x15, x14, (x12)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xperm8 x19, x17, x16
li x15, 1 # SDModel boundary_value: integer boundary operand
packh x18, x15, x18
li x16, 1 # SDModel boundary_value: integer boundary operand
czero.eqz x20, x16, x18
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
hsv.w x16, 0(x12)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
brev8 x13, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f15, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x16, rmm
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f17, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
sha512sum1 x14, x14
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bset x18, x17, x17
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x15, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x20, x14, x18
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sha512sig1 x15, x17
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x13, 55
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
aes64im x17, x20
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
orn x20, x15, x17
li x15, 0 # SDModel boundary_value: integer boundary operand
clmul x14, x15, x17
li x20, 0 # SDModel boundary_value: integer boundary operand
maxu x20, x20, x18
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x14, x16
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x18, x13, 7
li x20, 0 # SDModel boundary_value: integer boundary operand
mul x20, x20, x15
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 12(x9)
li x8, 31744 # Pseudo instruction for data-sensitive setup
fmv.h.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 64512 # Pseudo instruction for data-sensitive setup
fmv.h.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.h f14, f18, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
xperm8 x16, x19, x19
fence.i
fmaxm.d f17, f16, f16
csrrs x17, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
xori x18, x15, 1979
li x19, 1 # SDModel boundary_value: integer boundary operand
addiw x17, x19, -1136
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
czero.nez x14, x16, x17
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mul x13, x14
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
aes64ds x16, x16, x19
fence.i
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
c.sh x14, 0(x9)
li x16, 1 # SDModel boundary_value: integer boundary operand
czero.nez x16, x16, x17
li x8, 31745 # Pseudo instruction for data-sensitive setup
fmv.h.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.h x15, f13, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
hlvx.hu x15, 0(x8)
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x17, x13, x19
li x13, -1 # SDModel boundary_value: integer boundary operand
c.mul x14, x13
fminm.h f18, f20, f14
csrrs x16, fflags, x0
fadd.s f17, f13, f13, dyn
csrrs x15, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.fldsp f13, 8(sp)
csrrs x14, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x16, 8(sp)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x20, rtz
csrrs x20, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x19
csrrs x18, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x18, dyn
csrrs x19, fflags, x0
fminm.s f14, f19, f17
csrrs x15, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x20, x14
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x17, x15
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x13, x18, x17
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x20, x17, 17
fence.tso
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x17, x18, (x11)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clmulr x13, x17, x16
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
flh f14, 10(x11)
csrrs x14, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x18, x20
li x18, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x18, x16
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x16, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f14, f18, f17, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
xperm8 x14, x19, x17
li x19, 0 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x19, x14
li x15, 1 # SDModel boundary_value: integer boundary operand
sh1add x20, x15, x13
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.fld f13, 8(x12)
csrrs x18, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
clmulr x15, x19, x16
li x17, 1 # SDModel boundary_value: integer boundary operand
sh3add x13, x17, x17
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x18
csrrs x16, fflags, x0
li x8, 31745 # Pseudo instruction for data-sensitive setup
fmv.h.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.h.d f19, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clmulh x19, x16, x18
li x19, -1 # SDModel boundary_value: integer boundary operand
c.add x13, x19
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 16(x11)
li x14, -1 # SDModel boundary_value: integer boundary operand
aes64ks2 x14, x14, x15
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srai x15, x15, 48
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 32768 # Pseudo instruction for data-sensitive setup
fmv.h.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.h.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.h f15, f20, f15, f19, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orn x17, x17, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f17, f13, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
sllw x20, x19, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f16, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraiw x14, x16, 30
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x20, x17, (x11)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
aes64ks2 x14, x17, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f17, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add.uw x16, x14, x18
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
czero.nez x19, x13, x17
li x8, 32256 # Pseudo instruction for data-sensitive setup
fmv.h.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.h x15, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
aes64dsm x14, x14, x17
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x15, x19, (x9)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x17, x16, x19
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x15, x17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 32768 # Pseudo instruction for data-sensitive setup
fmv.h.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.h.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.h f19, f14, f13, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmsub.s f15, f16, f20, f20, dyn
csrrs x19, fflags, x0
fence.i
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
hlvx.wu x17, 0(x8)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
xori x16, x19, 2033
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.zext.w x15
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sha512sum0 x20, x20
li x15, 1 # SDModel boundary_value: integer boundary operand
aes64ks1i x20, x15, 8
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi x15, 18
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
brev8 x17, x17
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sha512sig0 x15, x18
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x16, x15, (x8)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
c.lh x15, 0(x10)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x17, x16, 27
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x13, x16, x15
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x17, rup
csrrs x18, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x13, x13
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
hsv.d x13, 0(x10)
li x13, -1 # SDModel boundary_value: integer boundary operand
srli x16, x13, 14
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x18, x20
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
or x13, x18, x16
fltq.h x18, f18, f17
csrrs x15, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
czero.nez x17, x20, x14
li x16, 1 # SDModel boundary_value: integer boundary operand
addw x14, x16, x18
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 2(x10)
csrrs x14, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x14, x14
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
hlv.h x16, 0(x10)
li x18, 1 # SDModel boundary_value: integer boundary operand
addi x19, x18, 310
li x10, 2415919072
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x17, x18, (x10)
li x18, -1 # SDModel boundary_value: integer boundary operand
rorw x13, x18, x15
li x19, -1 # SDModel boundary_value: integer boundary operand
roriw x19, x19, 28
li x13, -1 # SDModel boundary_value: integer boundary operand
czero.eqz x19, x13, x18
fmax.h f20, f19, f19
csrrs x18, fflags, x0
li x8, 31745 # Pseudo instruction for data-sensitive setup
fmv.h.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.h f14, f15, f17, f15, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
minu x18, x17, x14
fsgnjx.s f15, f13, f13
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x14, rne
csrrs x20, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
cpop x14, x13
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.h.wu f15, x20, rup
csrrs x20, fflags, x0
li x8, 31745 # Pseudo instruction for data-sensitive setup
fmv.h.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.h f13, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f14, x14, rmm
csrrs x15, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.addi x17, -26
feq.s x20, f14, f14
csrrs x17, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.h.w f14, x17, rne
csrrs x17, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
hlv.w x20, 0(x8)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
aes64ks2 x18, x15, x16
fleq.s x20, f14, f18
csrrs x14, fflags, x0
lui x20, 602112
fence iw, ir
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli x14, x15, 23
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x14, 12(sp)
li x19, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x13, x19, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
aes64ds x14, x17, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f20, f15, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.fld f15, 0(x10)
csrrs x17, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sha512sum1 x13, x20
li x15, -1 # SDModel boundary_value: integer boundary operand
czero.eqz x17, x15, x13
li x13, -1 # SDModel boundary_value: integer boundary operand
c.andi x13, -22
li x8, 31745 # Pseudo instruction for data-sensitive setup
fmv.h.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.h x13, f14, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f20, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f14, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f16, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x17, x18
li x15, 0 # SDModel boundary_value: integer boundary operand
mulh x15, x15, x16
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.fsdsp f19, 8(sp)
csrrs x19, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x16, x13
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x16, 44
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
aes64ks2 x14, x15, x13
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
hlv.wu x17, 0(x11)
fence.i
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xperm8 x17, x16, x19
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
hlv.w x14, 0(x12)
fminm.s f18, f13, f18
csrrs x18, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x17, 0(x8)
li x14, 1 # SDModel boundary_value: integer boundary operand
clzw x15, x14
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sext.h x13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f17, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f19, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1023 # Pseudo instruction for data-sensitive setup
fmv.h.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.h.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.h f17, f19, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x13, x20
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.h.l f17, x17, rne
csrrs x15, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
rev8 x13, x13
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
hsv.w x16, 0(x10)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
rolw x19, x18, x14
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x17, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f20, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
rol x20, x14, x16
li x8, 32256 # Pseudo instruction for data-sensitive setup
fmv.h.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.h x15, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.h.w f17, x19, dyn
csrrs x19, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x17, x14, (x12)
li x18, 0 # SDModel boundary_value: integer boundary operand
mulw x13, x18, x16
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
hlv.h x16, 0(x11)
li x11, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x20, 9(x11)
li x8, 32256 # Pseudo instruction for data-sensitive setup
fmv.h.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.h x16, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.li x15, 4
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.h.x f20, x14
csrrs x14, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1267984243489863963 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, -5119375077047091030 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f17, f20, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sha256sum1 x13, x19
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.fldsp f19, 0(sp)
csrrs x15, fflags, x0
fltq.s x14, f20, f14
csrrs x13, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
aes64esm x18, x17, x20
li x19, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x19, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x20, f15, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xperm8 x18, x19, x14
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
li x19, 0 # SDModel boundary_value: integer boundary operand
xperm8 x14, x19, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f16, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.s f18, f13, f20
csrrs x19, fflags, x0
fnmadd.d f20, f16, f17, f17, rtz
csrrs x13, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x13, x17, x19
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x19, x18
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
packw x14, x18, x17
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x14, x20, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f15, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
packw x20, x20, x18
li x8, 32256 # Pseudo instruction for data-sensitive setup
fmv.h.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.h x13, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x19, rne
csrrs x18, fflags, x0
li x11, 2415919041
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x15, x13, (x11)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xperm4 x16, x13, x17
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
hlv.h x16, 0(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f19, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 0(x10)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.zext.b x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x14, 8(x11)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.h.lu f19, x19, rdn
csrrs x15, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x15, x15, (x9)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1023 # Pseudo instruction for data-sensitive setup
fmv.h.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.h.x f15, x8 # Pseudo instruction for data-sensitive setup
fle.h x18, f20, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.h.x f15, x20
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
c.sh x14, 0(x8)
li x17, -1 # SDModel boundary_value: integer boundary operand
rori x15, x17, 17
li x14, 0 # SDModel boundary_value: integer boundary operand
czero.nez x18, x14, x17
feq.s x20, f16, f16
csrrs x16, fflags, x0
li x8, 32256 # Pseudo instruction for data-sensitive setup
fmv.h.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.h f13, f16, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x17
csrrs x20, fflags, x0
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x18, 2(x11)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x20, x16, 1
fence.tso
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f17, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fli.h f16, 1.5
csrrs x16, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x15, x20, 20
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f18, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.mul x13, x13
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
aes64ks2 x17, x20, x17
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x13, rup
csrrs x18, fflags, x0
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
c.sb x13, 2(x10)
li x16, 0 # SDModel boundary_value: integer boundary operand
c.add x15, x16
fli.s f16, 0.25
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f13, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919055
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoor.w.aqrl x14, x15, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmax.h f14, f16, f16
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.srli x13, 21
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltiu x16, x13, -47
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x14, 14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
max x18, x13, x20
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x13, 16(sp)
li x18, 1 # SDModel boundary_value: integer boundary operand
aes64dsm x20, x18, x14
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.fsdsp f15, 16(sp)
csrrs x17, fflags, x0
li x8, 32256 # Pseudo instruction for data-sensitive setup
fmv.h.x f16, x8 # Pseudo instruction for data-sensitive setup
flt.h x14, f16, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
c.slli x19, 1
li x15, 1 # SDModel boundary_value: integer boundary operand
c.zext.h x15
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
aes64esm x15, x13, x14
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x19, x13, (x10)
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
flh f20, 5(x8)
csrrs x15, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f18, f16, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x20, x17, 48
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
hsv.w x19, 0(x9)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x20, x17, 1910
li x14, 0 # SDModel boundary_value: integer boundary operand
pack x18, x14, x19
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x15, 0(x9)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sha256sig0 x16, x15
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x19, rmm
csrrs x20, fflags, x0
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x16, 16(x8)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x20, x20, 41
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoand.d.rl x20, x16, (x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x14, f18, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sha512sum0 x20, x19
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
hsv.h x20, 0(x9)
li x10, 2415919055
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x17, x20, (x10)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x15, x19, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f16, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f16, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fminm.d f14, f14, f18
csrrs x14, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
xperm8 x15, x18, x18
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
czero.eqz x19, x17, x15
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
c.slli x20, 41
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x16, 2(x9)
c.li x14, 14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f14, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x20, x17, (x10)
li x19, 1 # SDModel boundary_value: integer boundary operand
clmulr x13, x19, x15
li x8, 32256 # Pseudo instruction for data-sensitive setup
fmv.h.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.h x20, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x18
csrrs x18, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x13, x14
fmax.d f16, f15, f15
csrrs x19, fflags, x0
fli.s f20, 8.0
csrrs x13, fflags, x0
fli.d f17, 0.5
csrrs x15, fflags, x0
fminm.h f20, f19, f17
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f15, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x13, x17, x20
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 8(x11)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x18, 16(sp)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.zext.b x15
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
hlv.wu x19, 0(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f20, f19, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
orc.b x15, x13
li x8, 31745 # Pseudo instruction for data-sensitive setup
fmv.h.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.h x18, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x13, x16
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x19, x14, 22
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sha256sig0 x14, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -2258838722612357734 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -3925709404618425484 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f16, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.fsdsp f20, 0(sp)
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f17, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1023 # Pseudo instruction for data-sensitive setup
fmv.h.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.h.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.h f15, f20, f17, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.fsd f14, 16(x8)
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.h.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.h f17, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
mulw x19, x13, x18
c.lui x14, 0xffff8
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f16, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w x16, x15, (x8)
fmax.h f15, f20, f20
csrrs x19, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x13
csrrs x13, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x20, rtz
csrrs x19, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.rl x19, x18, (x8)
li x20, 1 # SDModel boundary_value: integer boundary operand
sra x19, x20, x15
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 0(x9)
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x19, rne
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f15, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fnmsub.d f15, f17, f17, f18, rne
csrrs x18, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sha256sum1 x17, x17
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
flh f14, 12(x12)
csrrs x20, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
aes64es x13, x19, x20
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
hlv.b x18, 0(x10)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x20, x17
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x17, x18, (x9)
li x18, 0 # SDModel boundary_value: integer boundary operand
aes64ks1i x13, x18, 8
li x17, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x15, x17, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f19, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
cpopw x18, x14
li x16, 1 # SDModel boundary_value: integer boundary operand
sha512sig1 x20, x16
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x19, 14(x10)
li x16, 1 # SDModel boundary_value: integer boundary operand
sltiu x14, x16, -1852
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.h.w f14, x15, rup
csrrs x20, fflags, x0
fmaxm.d f18, f15, f16
csrrs x20, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x16, x18, (x10)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
aes64im x17, x13
li x9, 2415919032 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x14, 1(x9)
fleq.h x15, f17, f20
csrrs x15, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
czero.eqz x15, x19, x13
fmaxm.d f20, f18, f19
csrrs x16, fflags, x0
fli.s f16, 2.5
csrrs x16, fflags, x0
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x16, 5(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 31745 # Pseudo instruction for data-sensitive setup
fmv.h.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.h x16, f15, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 32256 # Pseudo instruction for data-sensitive setup
fmv.h.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.h x18, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d x15, x14, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f13, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f16, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
rori x13, x18, 25
li x20, 85
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
csrrw x16, fcsr, x20
fsgnj.h f19, f13, f13
csrrs x13, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x13, x18, (x11)
li x14, 1 # SDModel boundary_value: integer boundary operand
srai x14, x14, 59
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x13, x19
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clmulr x19, x13, x14
li x8, 31745 # Pseudo instruction for data-sensitive setup
fmv.h.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.h x14, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x20, x18, (x9)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
hlvx.wu x19, 0(x12)
fltq.s x19, f20, f13
csrrs x13, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x13, x19, (x9)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
hlv.d x13, 0(x10)
li x18, -1 # SDModel boundary_value: integer boundary operand
sha512sum0 x15, x18
li x11, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 8(x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f15, f13, f19, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x15, x17, (x8)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f20, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmaxm.h f17, f14, f16
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 32256 # Pseudo instruction for data-sensitive setup
fmv.h.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.h x17, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x16, x14, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x15, f20, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x15, x20, x18
li x17, 0 # SDModel boundary_value: integer boundary operand
aes64ks2 x15, x17, x14
li x19, -1 # SDModel boundary_value: integer boundary operand
sha256sum0 x19, x19
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhsu x17, x13, x18
fence.i
fminm.h f17, f15, f20
csrrs x17, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
aes64ds x14, x14, x18
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x13, x18, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f14, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
c.sb x13, 3(x12)
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
rev8 x14, x13
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
czero.eqz x19, x18, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
slli x19, x18, 10
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1023 # Pseudo instruction for data-sensitive setup
fmv.h.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.h.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.h f20, f19, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x15, 36
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
hlv.h x15, 0(x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 32768 # Pseudo instruction for data-sensitive setup
fmv.h.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.h.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.h f20, f15, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fltq.s x20, f13, f14
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
brev8 x18, x15
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
brev8 x19, x16
li x14, 0 # SDModel boundary_value: integer boundary operand
rolw x14, x14, x17
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
srl x18, x18, x13
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clmulh x13, x19, x18
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orn x19, x15, x15
li x20, 0 # SDModel boundary_value: integer boundary operand
srliw x20, x20, 4
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x16, x18, x17
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x13, x13
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
hlv.wu x13, 0(x10)
li x16, -1 # SDModel boundary_value: integer boundary operand
bset x19, x16, x14
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sha512sum0 x17, x20
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x14, x16
li x8, 31745 # Pseudo instruction for data-sensitive setup
fmv.h.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.h f19, f16, f18, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
aes64ks1i x17, x18, 10
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
czero.eqz x18, x19, x20
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x15, x14, x20
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f17, 2(x10)
csrrs x20, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.h.x f14, x18
csrrs x16, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
sh2add x13, x17, x17
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
c.ebreak
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clmulr x19, x16, x17
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ori x18, x16, -814
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.sext.h x15
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x14, 10(x12)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
aes64ks2 x20, x15, x20
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.h.l f18, x18, rdn
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f14, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 32256 # Pseudo instruction for data-sensitive setup
fmv.h.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.h f20, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 32256 # Pseudo instruction for data-sensitive setup
fmv.h.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.h f18, f18, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 15(x8)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add x20, x20, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8881 # Pseudo instruction for data-sensitive setup
fmv.h.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 5894 # Pseudo instruction for data-sensitive setup
fmv.h.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.h f13, f14, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f19, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 4(x9)
li x10, 2415919067
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x13, x20, (x10)
li x8, 32256 # Pseudo instruction for data-sensitive setup
fmv.h.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.h x18, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.mul x14, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f13, f17, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 32256 # Pseudo instruction for data-sensitive setup
fmv.h.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.h f16, f13, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x17, x19, x15
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x15, 16(sp)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
aes64ds x18, x19, x16
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
binv x13, x16, x18
li x8, 32256 # Pseudo instruction for data-sensitive setup
fmv.h.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.h x17, f18, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
hlv.b x16, 0(x11)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x14, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f19, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
minu x14, x20, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
clmulr x20, x17, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
roriw x13, x20, 13
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f13, f20, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 12(x12)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
rorw x15, x17, x18
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x19, x14, (x8)
fminm.h f16, f16, f13
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
packh x19, x14, x14
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x17, 12(x9)
li x8, 31745 # Pseudo instruction for data-sensitive setup
fmv.h.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.h.s f18, f16, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fli.d f18, 1.75
csrrs x20, fflags, x0
fmaxm.s f16, f15, f15
csrrs x13, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 32768 # Pseudo instruction for data-sensitive setup
fmv.h.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.h.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.h f20, f19, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x16, x16, 19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f20, f17, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
hlv.h x20, 0(x9)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f16, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.zext.w x13
li x20, -1 # SDModel boundary_value: integer boundary operand
binv x19, x20, x18
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 13(x12)
li x8, 31745 # Pseudo instruction for data-sensitive setup
fmv.h.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.h x19, f14, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 3112708629 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2857616896 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f14, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bseti x20, x18, 11
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x20, x13, (x8)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
aes64im x15, x19
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x18, x16, 6
li x16, -1 # SDModel boundary_value: integer boundary operand
mulhsu x20, x16, x18
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x13, x15, x16
li x14, 0 # SDModel boundary_value: integer boundary operand
srai x19, x14, 44
li x13, 1 # SDModel boundary_value: integer boundary operand
c.addi x13, -3
fence rw, or
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.fldsp f20, 16(sp)
csrrs x17, fflags, x0
fadd.d f20, f15, f15, rmm
csrrs x18, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
add x20, x14, x20
li x15, 0 # SDModel boundary_value: integer boundary operand
aes64esm x20, x15, x16
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x13, 7
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.s x16, f20, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmsub.s f18, f15, f15, f14, rne
csrrs x14, fflags, x0
fence.tso
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
aes64ds x13, x13, x14
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x16, x15
li x18, -1 # SDModel boundary_value: integer boundary operand
c.addi x18, -23
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f19, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x18, x17
li x19, -1 # SDModel boundary_value: integer boundary operand
aes64es x13, x19, x18
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
aes64ks2 x20, x17, x18
fmaxm.d f19, f14, f15
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f17, f20, f16, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
sh2add x20, x14, x16
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x15, x19, x18
li x18, 0 # SDModel boundary_value: integer boundary operand
binvi x13, x18, 38
lui x18, 98304
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f13, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.d x18, f14, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
zext.h x14, x17
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
xor x14, x17, x16
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
rorw x14, x19, x20
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x17, x18, (x8)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x16, x13, (x8)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
xperm8 x19, x15, x14
fence.i
li x8, 31745 # Pseudo instruction for data-sensitive setup
fmv.h.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.h x15, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clmulr x13, x13, x19
li x14, -1 # SDModel boundary_value: integer boundary operand
sllw x13, x14, x19
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clmulr x20, x18, x17
fmaxm.h f17, f18, f20
csrrs x14, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xnor x18, x19, x14
li x8, 32256 # Pseudo instruction for data-sensitive setup
fmv.h.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.h f16, f20, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 32768 # Pseudo instruction for data-sensitive setup
fmv.h.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.h.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.h f17, f16, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x16
csrrs x15, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x18, x15, 539
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f19, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
aes64ds x13, x20, x19
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x20, x15, (x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f18, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x18, x16, x18
li x20, 0 # SDModel boundary_value: integer boundary operand
aes64ds x13, x20, x13
li x14, 1 # SDModel boundary_value: integer boundary operand
orn x19, x14, x14
li x8, 32256 # Pseudo instruction for data-sensitive setup
fmv.h.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.h x16, f13, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
or x19, x20, x15
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x20, x17, (x12)
fence rw, iow
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remu x20, x15, x13
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
hsv.h x14, 0(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f17, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 31745 # Pseudo instruction for data-sensitive setup
fmv.h.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.h f19, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmul.s f20, f17, f17, rdn
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x14, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 31743 # Pseudo instruction for data-sensitive setup
fmv.h.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 31743 # Pseudo instruction for data-sensitive setup
fmv.h.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.h.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.h f13, f16, f14, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f13, f19, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
fmadd.s f18, f16, f19, f19, rup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x15, x15, (x10)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
aes64ks2 x17, x18, x14
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x18, x17, (x8)
li x15, -1 # SDModel boundary_value: integer boundary operand
c.mul x14, x15
fli.h f16, 0x1.0p-4
csrrs x13, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
aes64im x16, x19
fminm.s f14, f15, f14
csrrs x16, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.h.lu f15, x15, dyn
csrrs x16, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.fldsp f14, 8(sp)
csrrs x14, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
aes64ks1i x19, x19, 1
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x19, x14, -701
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
aes64esm x19, x17, x20
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
czero.eqz x20, x17, x19
fence.i
li x8, 32256 # Pseudo instruction for data-sensitive setup
fmv.h.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.h f20, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x16, x15, 8
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f13, f14, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sha512sum1 x18, x13
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.h.lu f19, x17, rdn
csrrs x18, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
andn x14, x14, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f18, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add x18, x13, x14
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x13, rtz
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f13, f19, f18, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.addiw x15, -9
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
aes64ks2 x15, x18, x15
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 2-byte access
hlv.h x14, 0(x12)
csrrci x17, fcsr, 5
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
aes64esm x18, x17, x19
fdiv.s f16, f17, f17, rtz
csrrs x16, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clmul x20, x17, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1023 # Pseudo instruction for data-sensitive setup
fmv.h.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.h.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.h f15, f16, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
pack x14, x19, x18
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
rev8 x14, x14
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
aes64ks2 x16, x13, x13
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
hsv.d x19, 0(x8)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.zext.w x14
li x8, 31745 # Pseudo instruction for data-sensitive setup
fmv.h.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.h f18, f17, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sha512sum0 x20, x14
li x18, 1124081348
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
csrrc x16, dcsr, x18
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpopw x19, x14
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
packh x19, x19, x13
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orn x15, x15, x17
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x15, x20
c.nop
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
min x17, x17, x17
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x18, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2908434676 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 578711393 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f17, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f18, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
pack x15, x15, x18
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x19, x20, (x12)
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sha512sum0 x16, x18
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ori x19, x16, -789
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
mulhsu x14, x18, x16
li x18, 0 # SDModel boundary_value: integer boundary operand
addi x13, x18, 1491
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x15, x14, (x8)
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 4(x9)
li x16, -1 # SDModel boundary_value: integer boundary operand
ctz x16, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f15, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmadd.s f19, f13, f13, f16, dyn
csrrs x14, fflags, x0
fmaxm.d f19, f16, f18
csrrs x20, fflags, x0
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
fsh f14, 16(x12)
csrrs x15, fflags, x0
fleq.s x19, f14, f17
csrrs x19, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x17, x16
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
xperm8 x19, x16, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
aes64esm x20, x16, x13
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
c.sb x13, 3(x12)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x16, 30
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.ebreak
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.fsdsp f17, 0(sp)
csrrs x19, fflags, x0
li x9, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x15, 12(x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f14, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f13, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
lui x19, 184320
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 32768 # Pseudo instruction for data-sensitive setup
fmv.h.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.h.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.h f15, f18, f14, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.fld f15, 16(x11)
csrrs x16, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
aes64esm x14, x18, x13
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f18, f19, f15, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
binv x13, x15, x13
li x15, -1 # SDModel boundary_value: integer boundary operand
packw x13, x15, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addw x16, x17, x13
li x12, 2415919023 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 10(x12)
li x8, 2415919040
li x14, 0 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x14, x20, (x8)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
roriw x13, x14, 8
li x14, 0 # SDModel boundary_value: integer boundary operand
packw x18, x14, x16
fence.i
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.fsdsp f16, 0(sp)
csrrs x16, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
rol x20, x16, x16
fsgnj.s f17, f17, f17
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f19, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x20, 13(x10)
li x19, 0 # SDModel boundary_value: integer boundary operand
rev8 x18, x19
fence.i
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x13, 2
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
hsv.b x16, 0(x11)
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x13, x13
li x8, 32256 # Pseudo instruction for data-sensitive setup
fmv.h.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.h x15, f13, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 31745 # Pseudo instruction for data-sensitive setup
fmv.h.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.h f17, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
mulhsu x18, x20, x17
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
hlvx.wu x17, 0(x11)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x13, x20, x14
li x19, 0 # SDModel boundary_value: integer boundary operand
bclr x18, x19, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.lui x20, 0xfffe2

exit:
    li       t0, 1                  # always report success (exit code 0)
    la       t1, tohost
    sd       t0, 0(t1)
1:
    j        1b

    .align   2
trap_handler:
    csrr     t0, mepc               # offending PC
    csrr     t1, mcause             # trap cause
    slli     t5, t1, 1              # clear interrupt bit -> synchronous cause only
    srli     t1, t5, 1

    li       t2, 2                  # default length (compressed)
    li       t3, 2                  # illegal instruction -> mtval holds encoding
    beq      t1, t3, use_mtval
    li       t3, 1                  # instruction access fault
    beq      t1, t3, update_mepc
    li       t3, 12                 # instruction page fault
    beq      t1, t3, update_mepc

    lhu      t4, 0(t0)              # fetch lower half-word of instruction
    j        decode_length

use_mtval:
    csrr     t4, mtval              # mtval contains the faulting instruction

decode_length:
    andi     t4, t4, 3
    li       t3, 3
    bne      t4, t3, compressed_len
    li       t2, 4                  # standard 32-bit instruction
    j        update_mepc

compressed_len:
    li       t2, 2                  # compressed instruction

update_mepc:
    add      t0, t0, t2             # skip offending instruction
    csrw     mepc, t0
    csrw     mcause, x0
    csrw     mtval, x0
    csrw     mip, x0
    mret

    .section .tohost,"aw",@progbits
    .align   6
    .globl   tohost
    .globl   fromhost
tohost:
    .dword  0
fromhost:
    .dword  0
