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
li x13, 0x19e3fe6f827cbded
li x14, 0xcb22897d23d08657
li x15, 0xe8411d2fb3c95ea4
li x16, 0x641e9ffa38a07f02
li x17, 0x51977ae631ed4688
li x18, 0x31946960c00efe54
li x19, 0x627b395de5e7d043
li x20, 0xb0d4071b9bb1e37c
li x8, 0x902c73595ce80c3c
fmv.d.x f13, x8
li x8, 0xe3f0be71ec5af5c9
fmv.d.x f14, x8
li x8, 0x5dfd418204514862
fmv.d.x f15, x8
li x8, 0x48de391f090c94b
fmv.d.x f16, x8
li x8, 0xb37695d03b7f9c37
fmv.d.x f17, x8
li x8, 0xacfa477c1677cd7b
fmv.d.x f18, x8
li x8, 0x91a4ab6efad9b5c9
fmv.d.x f19, x8
li x8, 0xf140f3946e63aa1c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe2ffd3c593b94a8b
sd x10, 0(x9)
li x10, 0x6849b3c9aee1a28e
sd x10, 8(x9)
li x10, 0x9e8bdd8012c41e11
sd x10, 16(x9)
li x10, 0x6b36f9d0db64261e
sd x10, 24(x9)
li x10, 0xacdfafb5b2805c04
sd x10, 32(x9)
li x10, 0xb9ecac051d95a5e
sd x10, 40(x9)
li x10, 0xdc0660151fc72a8a
sd x10, 48(x9)
li x10, 0xdabb9aa21135af19
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x16, x20, (x9)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f15, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f15, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x16, x18, x16
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 0(x9)
csrrs x15, fflags, x0
add x16, x17, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f15, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fclass.s x18, f20
csrrs x13, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f17, f18, f20, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x20, x18, (x12)
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x15, x15, (x9)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
fltq.d x16, f16, f18
csrrs x14, fflags, x0
li x8, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x13, 9(x8)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
slti x14, x14, -1072
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x14, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f15, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmsub.s f17, f16, f16, f16, rne
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x18, x13
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.aq x18, x16, (x12)
bexti x13, x20, 32
li x10, 2415919042
li x14, -1 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x14, x18, (x10)
bset x18, x20, x16
c.xor x14, x13
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x16, rmm
csrrs x17, fflags, x0
c.nop
li x10, 2415919035
amoswap.w.aqrl x17, x20, (x10)
fsub.d f15, f17, f17, rmm
csrrs x20, fflags, x0
li x10, 2415919062
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x20, x14, (x10)
fence ir, r
c.subw x14, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 457014330967917149 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -8972835384800364633 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f18, f15, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x17, x20, x18
fround.d f20, f19, rup
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x15, x15, 24
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x20, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x19, x16, x15
fleq.s x19, f17, f20
csrrs x20, fflags, x0
lui x17, 929792
fence.i
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x18, x13, x16
cpop x13, x15
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
min x15, x17, x20
li x10, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 5(x10)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x16, x17, (x10)
c.ebreak
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x13, 1(x8)
or x17, x18, x15
fmaxm.d f19, f20, f17
csrrs x14, fflags, x0
min x16, x18, x14
li x20, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x20, x19
li x13, 1 # SDModel boundary_value: integer boundary operand
xor x13, x13, x15
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x16, x19, x19
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x18, 1(x12)
zext.h x20, x14
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x13, dyn
csrrs x19, fflags, x0
fence.tso
li x15, 0 # SDModel boundary_value: integer boundary operand
bext x20, x15, x16
fcvt.d.lu f20, x20, rtz
csrrs x13, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x15, x16
fmsub.s f16, f17, f18, f15, dyn
csrrs x18, fflags, x0
fence.i
li x20, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x20, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f15, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x17, 2(x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x18, f17, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x19, 5
li x13, 1 # SDModel boundary_value: integer boundary operand
minu x19, x13, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f13, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f14, x17
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
flt.d x19, f14, f14
csrrs x15, fflags, x0
fltq.s x20, f15, f14
csrrs x15, fflags, x0
fmaxm.s f15, f19, f17
csrrs x20, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w x15, x18, (x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2646027815 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1062305249 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f16, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919061
amomax.w.aqrl x18, x20, (x11)
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x20, x18, x15
fsqrt.s f15, f18, rmm
csrrs x19, fflags, x0
fdiv.d f16, f19, f18, rdn
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x18, f20, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x11, 2415919048
fsd f15, 2(x11)
csrrs x15, fflags, x0
li x10, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 14(x10)
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x16
csrrs x17, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x12)
fleq.s x17, f20, f13
csrrs x13, fflags, x0
li x9, 2415919054
c.sw x14, 8(x9)
li x18, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x18, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x20, x14, 611
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srl x18, x15, x14
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x19, f20, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x20, x13, (x10)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x20, x20
li x13, 1 # SDModel boundary_value: integer boundary operand
add.uw x14, x13, x14
li x14, -1 # SDModel boundary_value: integer boundary operand
minu x18, x14, x17
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x13, x14, 280
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x17, x15
feq.s x20, f16, f18
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f19, f18, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 3(x8)
csrrs x19, fflags, x0
fli.s f15, inf
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f15, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.lui x13, 0xffff9
li x13, -1 # SDModel boundary_value: integer boundary operand
srlw x17, x13, x15
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sra x19, x16, x15
li x19, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x19, x15
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x13, x15
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x18
csrrs x17, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
bseti x17, x16, 25
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mul x15, x16, x17
li x16, 1 # SDModel boundary_value: integer boundary operand
mulh x16, x16, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f15, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x17, x19, x14
li x15, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
rem x18, x15, x13
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
or x13, x17, x20
li x17, -1 # SDModel boundary_value: integer boundary operand
c.mv x20, x17
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
or x19, x19, x19
fminm.s f18, f20, f13
csrrs x16, fflags, x0
li x12, 2415919033
amomaxu.w.aqrl x13, x13, (x12)
li x18, -1 # SDModel boundary_value: integer boundary operand
add.uw x20, x18, x15
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x14, x19
li x12, 2415919035
fsw f13, 13(x12)
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f19, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fleq.s x13, f19, f19
csrrs x20, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x20, 8(x10)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x13, x15
fmadd.s f19, f19, f19, f17, rne
csrrs x13, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
mulhsu x19, x17, x19
li x13, 0 # SDModel boundary_value: integer boundary operand
sext.h x19, x13
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srlw x18, x19, x14
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srlw x14, x19, x18
bset x18, x18, x20
li x10, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x15, 10(x10)
fnmsub.d f20, f19, f14, f18, rmm
csrrs x19, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.aq x13, x18, (x10)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 0(x8)
li x12, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x18, 15(x12)
fmsub.d f15, f14, f19, f16, dyn
csrrs x16, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sub x16, x14, x18
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 5(x8)
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x14, 15(x11)
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x17, 13(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f17, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
slti x15, x13, 1784
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f13, f17, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fleq.d x13, f17, f15
csrrs x15, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
clzw x17, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f17, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f20, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x17, x18, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f17, f19, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.d x20, f16, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f17, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsqrt.d f19, f19, dyn
csrrs x18, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x20, x14
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.rl x16, x16, (x9)
li x16, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x16, x20
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x17, x15, 7
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x14, x17, 15
fence.i
fclass.s x18, f19
csrrs x19, fflags, x0
addw x14, x19, x14
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x17, x14, x16
cpop x17, x13
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f19, f19, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x15, 16(x11)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sra x17, x17, x18
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x18, 4(x10)
ctzw x15, x17
fence.i
fleq.d x18, f13, f16
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f14, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
subw x14, x17, x19
fli.s f19, 3.0
csrrs x16, fflags, x0
andi x16, x14, -368
li x13, -1 # SDModel boundary_value: integer boundary operand
srli x18, x13, 22
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
c.nop
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 0(sp)
c.li x20, -9
c.li x14, -5
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 4(x10)
li x8, 2415919064
li x18, 1 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x18, x13, (x8)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f16, 0(x10)
csrrs x15, fflags, x0
fsgnjx.s f14, f18, f19
csrrs x15, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x18, 16(sp)
divw x18, x14, x13
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srai x14, 8
fminm.s f19, f14, f13
csrrs x13, fflags, x0
fround.s f14, f13, rmm
csrrs x15, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x14, x16, x18
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
subw x19, x13, x19
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x16, 12(x10)
fadd.s f14, f20, f18, dyn
csrrs x20, fflags, x0
c.ebreak
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrci x15, dcsr, 10
max x17, x15, x13
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srai x20, x16, 44
fmaxm.d f17, f15, f13
csrrs x14, fflags, x0
fnmsub.s f17, f13, f18, f16, dyn
csrrs x13, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x15, 12(sp)
bext x19, x17, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f15, f16, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f20, f13, f18, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
srl x19, x17, x19
fli.d f14, 4.0
csrrs x15, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x16, x20, 47
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 12(x10)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulw x18, x14, x16
c.addiw x13, 10
li x17, -1 # SDModel boundary_value: integer boundary operand
sext.h x19, x17
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x17, 15(x11)
li x17, 1 # SDModel boundary_value: integer boundary operand
sra x20, x17, x18
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x14, x19, x17
c.nop
fnmadd.s f17, f20, f20, f16, rtz
csrrs x19, fflags, x0
mulw x18, x17, x16
divw x15, x15, x17
fence.i
li x9, 2415919065
lhu x17, 10(x9)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srli x14, 62
li x18, -1 # SDModel boundary_value: integer boundary operand
sh1add x16, x18, x19
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x20, x17, 20
li x16, 16
li x16, 0 # SDModel boundary_value: integer boundary operand
csrrw x20, fcsr, x16
li x13, 1 # SDModel boundary_value: integer boundary operand
clz x16, x13
fence.i
li x12, 2415919040
ld x16, 15(x12)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x15, x16, x14
sllw x16, x14, x15
li x9, 2415919044
amominu.w x19, x19, (x9)
feq.s x20, f14, f13
csrrs x20, fflags, x0
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x20, 10(x11)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x14, 0(sp)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f15, f18, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x16, 8
li x19, 0 # SDModel boundary_value: integer boundary operand
sext.b x15, x19
fdiv.s f14, f19, f19, rdn
csrrs x13, fflags, x0
fadd.s f20, f19, f18, dyn
csrrs x18, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f17, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 3(x8)
csrrs x20, fflags, x0
sh1add.uw x15, x19, x19
fsgnjx.d f17, f14, f13
csrrs x16, fflags, x0
c.lui x15, 0x1b
li x2, -1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fcvt.d.s f13, f20
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f17, f13, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x14, 43
mulh x19, x18, x13
li x16, -1 # SDModel boundary_value: integer boundary operand
sraw x19, x16, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f14, f20, f17, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
slli.uw x17, x17, 31
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
sraiw x18, x14, 9
fli.d f19, 0x1.0p-16
csrrs x14, fflags, x0
li x10, 2415919056
c.sw x15, 12(x10)
li x11, 2415919066
li x14, -1 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x14, x16, (x11)
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divu x15, x19, x15
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x16, x14, x16
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x14, x14, x13
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x17, dyn
csrrs x17, fflags, x0
fminm.s f19, f20, f19
csrrs x13, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x14, x16, x20
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x18, x19, (x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.d x13, f15, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919057
amomaxu.d.aqrl x16, x19, (x10)
fcvt.wu.s x19, f15, dyn
csrrs x20, fflags, x0
binv x14, x20, x18
li x15, 1 # SDModel boundary_value: integer boundary operand
c.srli x15, 3
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x13, x15, x18
fcvt.w.d x17, f16, dyn
csrrs x14, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x15, x14, x18
li x9, 2415919057
c.sw x14, 0(x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f15, f18, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f13, f20, f18, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x9, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x16, 13(x9)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x15, 63
sh2add x13, x14, x17
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x16, x15, (x8)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add x13, x19, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f16, f17, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x14, x19, (x9)
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f16, 2(x10)
csrrs x16, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f13, x17, rtz
csrrs x20, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x20, 9(x11)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x15, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f17, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x15, x14
li x15, 2
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrs x13, fflags, x15
li x16, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x16, rdn
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x14, f15, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fcvt.d.wu f13, x18
csrrs x13, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x15, x13
fmadd.d f19, f19, f15, f14, rne
csrrs x13, fflags, x0
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 12(x11)
fence.i
remw x14, x16, x20
li x10, 2415919050
amoor.d.aqrl x15, x20, (x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f16, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x19
csrrs x16, fflags, x0
c.sub x14, x14
csrrsi x14, mtval, 0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x15, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 607806178 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 457651230 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f18, f17, f15, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f13, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
srl x14, x20, x19
li x10, 2415919045
amomax.d.aq x18, x13, (x10)
fmax.s f13, f20, f17
csrrs x16, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
binvi x17, x19, 21
binvi x15, x20, 56
c.li x18, -1
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x14, x18, (x8)
li x17, -1 # SDModel boundary_value: integer boundary operand
sllw x13, x17, x20
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x13, x19
c.add x20, x18
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x16, x14, x18
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 7(x12)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x17, x17, x14
sra x14, x20, x15
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x15, x19, x16
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x14, x15, 1692
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fleq.d x20, f16, f15
csrrs x20, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f19, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x16, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 5(x12)
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x13, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x20, x15, 655
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrwi x19, mtval, 8
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f20, f14, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
c.add x13, x17
li x12, 2415919046
amomax.w x17, x19, (x12)
li x17, 0 # SDModel boundary_value: integer boundary operand
bexti x15, x17, 17
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.aq x14, x15, (x10)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x14, x15
c.li x13, 19
li x15, 0 # SDModel boundary_value: integer boundary operand
bexti x16, x15, 42
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x20, x19, x13
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x18, 14(x8)
li x10, 2415919043
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x14, x14, (x10)
clzw x16, x17
li x16, 0 # SDModel boundary_value: integer boundary operand
slli x16, x16, 42
cpopw x19, x13
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x20, 18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f18, f13, f14, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x17, x18, (x8)
fminm.s f15, f15, f15
csrrs x17, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x18, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f14, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919071
li x13, -1 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x13, x19, (x10)
fmaxm.s f20, f18, f14
csrrs x14, fflags, x0
csrrsi x17, mtval, 19
sh3add x15, x13, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f18, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
lui x15, 921600
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.d x15, f13, f14 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x18, x18, x18
div x16, x15, x14
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x18, x20, 1067
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x16, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f17, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f19, f14, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
lui x19, 1044480
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
maxu x17, x17, x13
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 0(x12)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x16, x14
remw x14, x20, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f15, f15, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
sll x20, x16, x16
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x19, 12(x9)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x18, x18, 32
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x15, x13, 30
fence.i
li x17, 0 # SDModel boundary_value: integer boundary operand
mulhu x15, x17, x14
li x20, 0 # SDModel boundary_value: integer boundary operand
bexti x16, x20, 33
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.rl x15, x17, (x10)
li x9, 2415919056
fsd f20, 5(x9)
csrrs x18, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
cpopw x13, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
mulh x16, x15, x17
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x16, rtz
csrrs x13, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x13, 26
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f17, f14, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 16(sp)
li x16, 0 # SDModel boundary_value: integer boundary operand
srai x15, x16, 9
fmv.x.d x14, f20
csrrs x18, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x19, x16, 34
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x14, x20, x15
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x13, x14
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.rl x13, x15, (x12)
li x8, 2415919044
ld x13, 2(x8)
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f13, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x20, 8(x12)
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srli x15, 7
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f18, f15, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
or x19, x15, x15
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x19, x16, x20
fminm.s f20, f16, f19
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f17, f20, f16, f13, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
slt x18, x20, x20
li x19, 1 # SDModel boundary_value: integer boundary operand
sllw x18, x19, x17
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remu x17, x19, x17
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x18, x18, x16
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x19, 16(sp)
li x18, 1 # SDModel boundary_value: integer boundary operand
slti x20, x18, 937
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x18
csrrs x14, fflags, x0
li x9, 2415919038
sd x16, 7(x9)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x14, x13, x18
fence.i
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.rl x15, x14, (x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f15, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
and x15, x17, x14
maxu x14, x14, x17
fsgnjn.d f15, f19, f19
csrrs x15, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
and x15, x14, x16
fcvt.s.lu f14, x16, rne
csrrs x17, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x14, x19, x19
li x17, -1 # SDModel boundary_value: integer boundary operand
bclr x15, x17, x18
fnmadd.d f19, f18, f17, f16, dyn
csrrs x19, fflags, x0
fmv.x.w x16, f13
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x14, rup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f20, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x18, x20, x13
fence.i
min x18, x14, x16
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.rl x16, x18, (x10)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fminm.d f16, f19, f19
csrrs x17, fflags, x0
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x16, 10(x11)
slti x19, x20, 842
remu x19, x20, x16
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 0(x11)
lui x20, 368640
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
srai x16, x20, 55
li x8, 2415919067
sb x14, 13(x8)
fence.i
sra x18, x13, x15
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d x16, x18, (x10)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x16, x13, (x11)
divu x17, x17, x16
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f19, f17, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919040
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x15, x13, (x10)
fleq.d x13, f19, f13
csrrs x13, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f15, x16, dyn
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x17, f16, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919066
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x17, x14, (x11)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x19, x13, x18
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x16, x19, x15
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x20, 8(x10)
srliw x15, x13, 4
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f18, f15, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmax.s f13, f18, f20
csrrs x14, fflags, x0
froundnx.d f18, f18, rtz
csrrs x18, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f20, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f15, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bexti x14, x14, 18
sh2add x16, x15, x16
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 8(x10)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x18, 16(sp)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x18, f17, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
maxu x16, x20, x19
fence.i
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f17, 11(x9)
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f20, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
srai x17, x15, 62
li x14, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x14, x16
c.li x18, -24
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f20, f15, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f17, f15, f14, f17, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.lu.d x13, f16, rup
csrrs x19, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
add x16, x15, x15
sh2add.uw x13, x20, x18
c.andi x13, -2
li x17, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x17, x19
li x14, -1 # SDModel boundary_value: integer boundary operand
orc.b x15, x14
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f18, f13, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
bclr x16, x14, x16
remw x17, x20, x19
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x13, 57
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x18, 8(x9)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x14, x15, x14
ctzw x15, x18
flt.d x16, f15, f19
csrrs x17, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
addw x17, x15, x16
c.nop
mulw x19, x18, x15
li x10, 2415919069
c.sd x14, 8(x10)
li x18, 0 # SDModel boundary_value: integer boundary operand
min x19, x18, x18
li x15, 0 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x15, x15
sra x15, x14, x19
li x16, -1 # SDModel boundary_value: integer boundary operand
ctzw x14, x16
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x19, 0(sp)
li x12, 2415919035
amoor.d.aq x18, x20, (x12)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi x14, -24
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x15, x19
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.rl x19, x14, (x10)
slti x13, x15, 523
li x16, 0 # SDModel boundary_value: integer boundary operand
binv x14, x16, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f14, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
ori x19, x14, -1973
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f14, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.d f16, f13, f18
csrrs x17, fflags, x0
c.ebreak
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x20, 4(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f14, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f16, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f20, f14, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x14, x17, (x8)
fminm.s f20, f16, f14
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x18, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
sh3add.uw x14, x13, x15
andi x14, x15, 57
addw x15, x16, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f14, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsub.s f13, f20, f13, dyn
csrrs x15, fflags, x0
li x11, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x14, 7(x11)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x15, x13
li x9, 2415919068
amoswap.d.rl x18, x20, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f17, f13, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
maxu x18, x17, x13
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x15
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f13, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
feq.d x15, f17, f17
csrrs x18, fflags, x0
fmin.d f17, f19, f17
csrrs x17, fflags, x0
froundnx.s f20, f19, rup
csrrs x14, fflags, x0
li x15, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x19, x15, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f19, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x19, x13, (x12)
fence.i
fleq.d x16, f19, f19
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f20, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919034
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x17, x20, (x9)
li x16, 1074273552
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x19, dcsr, x16
fltq.d x18, f17, f19
csrrs x19, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x14, x13, x15
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sra x15, x18, x18
li x20, 1 # SDModel boundary_value: integer boundary operand
srliw x20, x20, 31
li x2, 2415919032
c.lwsp x20, 8(sp)
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f16, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f15, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmadd.s f20, f18, f15, f15, dyn
csrrs x14, fflags, x0
fcvt.d.wu f17, x17
csrrs x17, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srai x13, 1
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f19, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 6477529229877635992 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f13, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fmaxm.s f17, f17, f19
csrrs x20, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f18, x16, rup
csrrs x20, fflags, x0
li x9, 2415919052
amomaxu.d.aqrl x14, x18, (x9)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f18, f19, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x15, x19, x13
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x15, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f18, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x15, x14, x17
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f17, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x17, 18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f19, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.rl x14, x20, (x12)
li x15, 1 # SDModel boundary_value: integer boundary operand
add.uw x18, x15, x19
fence iow, w
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x17, x15, x15
li x13, -1 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x18, 8(x9)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x14, dyn
csrrs x15, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x15, x19, (x11)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f13, f15, f18, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sraiw x14, x19, 7
froundnx.d f14, f20, rup
csrrs x14, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add x13, x18, x15
fadd.d f13, f18, f13, dyn
csrrs x13, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x14, rne
csrrs x17, fflags, x0
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f18, 11(x10)
csrrs x17, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srli x14, 11
addw x19, x14, x18
fltq.s x20, f19, f15
csrrs x13, fflags, x0
fleq.d x20, f19, f13
csrrs x13, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x20
csrrs x20, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.rl x19, x17, (x8)
binv x17, x19, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x18, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
ctzw x19, x20
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x15, x17, 45
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f14, f18, f15, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.or x15, x15
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f19, f20, f18, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
xori x20, x14, -1680
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
bset x20, x15, x15
li x10, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f18, 9(x10)
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f20, f14, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 0(x8)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
sltu x20, x17, x15
li x9, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x14, 5(x9)
li x10, 2415919064
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x18, x17, (x10)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f14, f13, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
binv x15, x18, x20
fminm.s f18, f15, f17
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f20, f15, f20, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.l f14, x13, rne
csrrs x17, fflags, x0
fsgnjx.d f15, f13, f15
csrrs x20, fflags, x0
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x13, 7(x12)
li x14, 0 # SDModel boundary_value: integer boundary operand
mulhsu x19, x14, x13
li x11, 2415919061
amomax.w.rl x14, x14, (x11)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhsu x16, x15, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f15, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x17, x18, (x12)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x14, x14, x13
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x14, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f18, f14, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f20, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x18, 6(x10)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x16, x19, 23
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x16, x19, x15
fence.i
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x18, x20, (x9)
lui x20, 16384
li x18, 0 # SDModel boundary_value: integer boundary operand
sext.h x13, x18
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.or x15, x14
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x17, x14
c.ebreak
li x13, 0 # SDModel boundary_value: integer boundary operand
srli x20, x13, 27
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
fmsub.d f20, f19, f14, f14, rdn
csrrs x17, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x18, 0(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.d f20, f15, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x13, x15, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f15, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsgnjx.s f20, f16, f14
csrrs x19, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
andi x15, x15, 2031
li x11, 2415919044
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x18, x20, (x11)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x13, x16, (x11)
fcvt.l.s x20, f17, rup
csrrs x19, fflags, x0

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