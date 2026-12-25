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
li x13, 0x5a75ce0bd2e7dfa6
li x14, 0x4e4a7e3f7d4255ea
li x15, 0xd1e584566d8892d5
li x16, 0x48b178accd2602b6
li x17, 0xf7e86f20197c131f
li x18, 0x57e6a0298ba5eda5
li x19, 0x45ce125480720a9e
li x20, 0xa52cc8817e777886
li x8, 0x5e2834f9a26aba82
fmv.d.x f13, x8
li x8, 0x122cd30429a3e943
fmv.d.x f14, x8
li x8, 0xfbb12a4c891adaa9
fmv.d.x f15, x8
li x8, 0xde45b9f363947d22
fmv.d.x f16, x8
li x8, 0x357e4743dbd5343
fmv.d.x f17, x8
li x8, 0x2e563a5cc89d24a6
fmv.d.x f18, x8
li x8, 0x6472250221220f40
fmv.d.x f19, x8
li x8, 0x6f7170be5b241342
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x89e159feba9d04c
sd x10, 0(x9)
li x10, 0xd153917ab15dec47
sd x10, 8(x9)
li x10, 0x31e47f51b8a1e4a1
sd x10, 16(x9)
li x10, 0xdb1cf269dbae8a13
sd x10, 24(x9)
li x10, 0x7e9eb7b1febdda78
sd x10, 32(x9)
li x10, 0xb25362844221b45f
sd x10, 40(x9)
li x10, 0xa63189776a5a9677
sd x10, 48(x9)
li x10, 0x7a519d80249efb3d
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x17, x18, x18
fcvtmod.w.d x17, f17, rtz
csrrs x19, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 603126817 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 3916974267 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f14, f17, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
c.xor x13, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f20, f16, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
binv x14, x19, x18
add.uw x14, x14, x15
fnmadd.d f13, f16, f14, f17, rup
csrrs x15, fflags, x0
srl x18, x13, x13
li x12, 2415919037
c.lw x15, 4(x12)
sraw x18, x16, x14
slli.uw x17, x17, 28
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x18, x16, 13
li x11, 2415919042
amominu.d.rl x17, x18, (x11)
fcvt.s.lu f17, x16, rmm
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f16, f20, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
add x17, x15, x15
fence.i
csrrci x17, cycle, 16
fltq.d x20, f18, f16
csrrs x14, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x16, 12(sp)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x18, x14, x17
add x18, x17, x18
fdiv.d f18, f16, f16, dyn
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x14, x15, (x10)
li x2, 2415919035
c.ldsp x13, 16(sp)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclri x15, x20, 50
fsgnj.s f19, f14, f19
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f17, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f20, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919067
amoand.w.aq x17, x20, (x9)
li x8, 2415919048
amomaxu.w.rl x15, x19, (x8)
fcvt.s.l f19, x14, rne
csrrs x15, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x17, x17, x17
fmin.d f19, f16, f20
csrrs x14, fflags, x0
fmax.s f20, f19, f19
csrrs x15, fflags, x0
froundnx.s f13, f16, dyn
csrrs x20, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add x13, x15, x16
fleq.d x14, f16, f20
csrrs x20, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x14, x18, (x9)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x20, dyn
csrrs x20, fflags, x0
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 3(x8)
fdiv.d f19, f18, f18, rmm
csrrs x16, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x18, x18, x15
li x16, 1 # SDModel boundary_value: integer boundary operand
orc.b x16, x16
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f19, x20
csrrs x18, fflags, x0
fence w, rw
li x16, 0 # SDModel boundary_value: integer boundary operand
binvi x17, x16, 38
fltq.s x14, f14, f18
csrrs x20, fflags, x0
fcvt.lu.s x15, f17, rup
csrrs x17, fflags, x0
li x12, 2415919047
amoswap.d x19, x17, (x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f17, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
add x14, x16, x14
fsqrt.d f15, f13, rne
csrrs x17, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
mulh x13, x20, x18
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
or x19, x14, x15
fmsub.s f14, f15, f19, f18, dyn
csrrs x14, fflags, x0
fence iow, w
slti x14, x19, 1780
fround.s f18, f16, dyn
csrrs x17, fflags, x0
addiw x18, x14, 248
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fsgnj.s f15, f15, f15
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f14, f18, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x13, x13
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sraw x19, x20, x14
li x10, 2415919070
c.sw x15, 12(x10)
li x11, 2415919054
amoadd.w.aq x18, x19, (x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f15, f20, f17, f18, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x15, x17, x13
bseti x17, x18, 55
fminm.d f14, f19, f18
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f19, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnjn.s f18, f16, f20
csrrs x16, fflags, x0
li x12, 2415919038
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x13, x13, (x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x19, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.addiw x14, -31
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x15, x17, (x10)
li x15, 0 # SDModel boundary_value: integer boundary operand
slliw x18, x15, 11
sll x19, x18, x19
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add.uw x19, x16, x16
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x17, x14, x18
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x15, 12(sp)
li x9, 2415919058
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x18, x20, (x9)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x19, x20, x16
fence.i
fsgnjn.d f14, f13, f18
csrrs x15, fflags, x0
c.lui x19, 0xffff5
fsub.s f18, f20, f15, rdn
csrrs x16, fflags, x0
fcvtmod.w.d x18, f17, rtz
csrrs x15, fflags, x0
fround.d f16, f17, rne
csrrs x17, fflags, x0
mulw x14, x13, x16
addw x17, x16, x13
li x17, 1 # SDModel boundary_value: integer boundary operand
mulw x20, x17, x19
ctz x17, x19
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add x15, x15, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f18, rdn # Post data-sensitive cleanup
csrrs x14, fflags, x0
sext.b x14, x16
li x8, 2415919039
amomin.d.aqrl x14, x14, (x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f17, f19, f20, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.addiw x13, -23
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x13, x14, (x8)
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x14, x20, 9
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x19, x13, (x11)
c.li x14, -20
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x18, x20
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
c.slli x16, 20
fcvt.s.lu f16, x13, rdn
csrrs x14, fflags, x0
sll x17, x13, x13
li x20, 0 # SDModel boundary_value: integer boundary operand
and x13, x20, x18
li x8, 2415919049
amoor.d.aqrl x16, x16, (x8)
fltq.d x20, f17, f20
csrrs x14, fflags, x0
mulhu x13, x17, x16
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x19, x14
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 0(x10)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f18, f16, f13, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.addi x20, 3
c.slli x16, 9
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
clzw x18, x15
fnmsub.d f13, f19, f13, f13, rne
csrrs x15, fflags, x0
remw x20, x15, x16
c.add x14, x19
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x20, x13, 33
li x9, 2415919045
fsw f20, 3(x9)
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
cpopw x14, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f13, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919038
sb x20, 3(x9)
fleq.d x13, f18, f19
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f14, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fcvt.wu.d x20, f19, rne
csrrs x14, fflags, x0
li x11, 2415919069
lb x17, 11(x11)
li x15, 1 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x8, 2415919064
amoadd.w x19, x14, (x8)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
slli.uw x13, x19, 1
fltq.d x18, f20, f20
csrrs x16, fflags, x0
fmax.s f19, f17, f14
csrrs x19, fflags, x0
li x10, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 2(x10)
csrrs x19, fflags, x0
fltq.s x16, f20, f14
csrrs x15, fflags, x0
orc.b x16, x17
sh3add x13, x14, x20
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x18, 13(x8)
max x16, x14, x19
c.andi x13, 19
li x9, 2415919072
amomaxu.w.rl x15, x13, (x9)
froundnx.s f14, f19, rtz
csrrs x20, fflags, x0
li x10, 2415919038
amoadd.d x18, x18, (x10)
fmv.w.x f20, x14
csrrs x15, fflags, x0
feq.s x17, f17, f17
csrrs x16, fflags, x0
or x20, x15, x13
li x10, 2415919052
fld f20, 12(x10)
csrrs x14, fflags, x0
fence.i
rem x16, x14, x19
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
minu x15, x13, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f18, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 10(x8)
li x11, 2415919061
fld f17, 0(x11)
csrrs x17, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x15, x19
fsqrt.d f19, f17, rdn
csrrs x17, fflags, x0
li x2, 2415919049
c.sdsp x16, 16(sp)
c.li x14, -15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f16, f13, f19, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 8(x9)
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
remw x14, x20, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f20, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x12, 2415919052
amoadd.d x13, x13, (x12)
mulw x19, x16, x13
c.ebreak
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x19, f15, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
slli.uw x13, x16, 27
fence.tso
fcvt.d.lu f16, x15, dyn
csrrs x16, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f17, x18
csrrs x17, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x15, x20, x13
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
rem x15, x16, x17
fence.i
divu x19, x20, x15
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x17, x17, x17
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x13, x13
li x16, 0 # SDModel boundary_value: integer boundary operand
srli x14, x16, 16
li x13, 1 # SDModel boundary_value: integer boundary operand
sltiu x16, x13, 436
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 0(x8)
li x15, 1 # SDModel boundary_value: integer boundary operand
ctz x17, x15
bexti x20, x19, 5
li x9, 2415919042
amomaxu.w x20, x19, (x9)
li x12, 2415919065
amomaxu.d x15, x13, (x12)
fdiv.d f19, f15, f14, dyn
csrrs x13, fflags, x0
srl x16, x16, x15
clzw x17, x15
add.uw x19, x15, x13
li x2, 2415919047
c.sdsp x19, 0(sp)
fsgnj.s f14, f13, f14
csrrs x19, fflags, x0
fsub.d f18, f15, f16, dyn
csrrs x13, fflags, x0
li x8, 2415919040
amoand.d.aqrl x13, x16, (x8)
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f20, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919033
amomin.d.aqrl x17, x18, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f13, f14, f15, f17, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x17, x19
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 15(x8)
li x15, 0 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 291899873 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f18, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
froundnx.s f14, f17, dyn
csrrs x16, fflags, x0
fleq.d x19, f16, f19
csrrs x15, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x14, 8(sp)
fcvt.lu.d x19, f20, rdn
csrrs x16, fflags, x0
fadd.s f18, f20, f13, dyn
csrrs x14, fflags, x0
srli x20, x17, 23
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f15, f14, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x14, dyn
csrrs x13, fflags, x0
fnmadd.s f14, f16, f16, f18, rtz
csrrs x19, fflags, x0
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x16, 0(sp)
min x20, x17, x20
fmin.d f14, f13, f13
csrrs x15, fflags, x0
c.srli x15, 49
mulhsu x14, x13, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -6978698214943102914 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -3949807455042748083 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f15, f19, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f17, f14, f13, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
bext x15, x20, x13
li x10, 2415919052
ld x20, 5(x10)
fdiv.d f17, f16, f14, rtz
csrrs x18, fflags, x0
fnmsub.d f19, f17, f17, f18, rup
csrrs x20, fflags, x0
li x15, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x15, x19
mulhsu x14, x14, x16
fcvt.s.w f19, x14, rmm
csrrs x19, fflags, x0
li x8, 2415919072
amoswap.d x20, x13, (x8)
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x18, 12(x12)
li x12, 2415919038
amoxor.d.aq x18, x16, (x12)
li x12, 2415919050
sh x15, 16(x12)
li x8, 2415919069
lh x19, 14(x8)
li x13, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x13, x18
c.li x20, -18
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
div x14, x13, x17
fnmadd.s f14, f18, f15, f16, rdn
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f16, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x20, x18
fnmadd.s f18, f20, f19, f15, dyn
csrrs x18, fflags, x0
li x11, 2415919057
c.ld x13, 16(x11)
fence.i
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
bseti x15, x19, 16
li x17, 0 # SDModel boundary_value: integer boundary operand
bset x17, x17, x13
fminm.d f16, f18, f19
csrrs x17, fflags, x0
li x10, 2415919070
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x19, x18, (x10)
fmv.d.x f20, x14
csrrs x19, fflags, x0
li x9, 2415919055
amomaxu.w.aq x17, x16, (x9)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
slliw x13, x19, 8
li x16, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x16, dyn
csrrs x15, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clzw x20, x18
xori x20, x13, -1725
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
and x18, x15, x17
orc.b x15, x15
fcvt.d.l f16, x13, dyn
csrrs x20, fflags, x0
li x11, 2415919043
ld x19, 9(x11)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f13, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
sraiw x15, x13, 5
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x18, x15, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnjx.s f19, f20, f14
csrrs x16, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x17, x16, x20
fminm.d f17, f20, f13
csrrs x13, fflags, x0
sext.b x20, x14
li x12, 2415919072
li x16, -1 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x16, x16, (x12)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x14, x19, x13
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x18, 0(sp)
li x15, -1 # SDModel boundary_value: integer boundary operand
srai x20, x15, 31
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f15, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.subw x13, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f18, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x13, x14
fcvt.d.lu f20, x18, dyn
csrrs x17, fflags, x0
fcvt.w.d x16, f18, dyn
csrrs x17, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x8, 2415919063
amomaxu.d.aqrl x20, x17, (x8)
fsgnjx.d f14, f18, f18
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f20, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919042
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x19, x14, (x9)
fence.i
fcvt.d.lu f17, x15, rmm
csrrs x15, fflags, x0
andi x13, x15, 1947
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x19, f19, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
sh3add x17, x13, x17
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.l f20, x15, dyn
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x17, 0(x10)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x20, x19, x16
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
ctzw x16, x15
li x16, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x16, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f14, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
binv x19, x15, x14
li x2, 2415919043
c.sdsp x19, 0(sp)
c.add x13, x20
li x2, 2415919048
c.lwsp x14, 16(sp)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x15, x16, 1748
cpopw x13, x14
fround.d f14, f19, rtz
csrrs x19, fflags, x0
fcvt.s.lu f19, x17, dyn
csrrs x15, fflags, x0
fmsub.s f16, f16, f13, f14, rdn
csrrs x18, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x19, rmm
csrrs x17, fflags, x0
fadd.s f18, f17, f17, dyn
csrrs x19, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
li x20, 0 # SDModel boundary_value: integer boundary operand
srai x18, x20, 58
li x8, 2415919043
li x15, 1 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x15, x14, (x8)
ori x14, x16, 171
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x12, 2415919068
amoor.w.aq x20, x13, (x12)
fcvt.l.d x18, f19, rtz
csrrs x14, fflags, x0
fsgnjn.s f20, f13, f13
csrrs x17, fflags, x0
li x2, 2415919049
c.ldsp x14, 8(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f18, f16, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919070
amomin.d.aq x14, x18, (x10)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d x17, x20, (x8)
zext.h x15, x18
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
ori x16, x15, -252
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f13, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fcvt.d.s f16, f20
csrrs x19, fflags, x0
li x2, 2415919032
c.sdsp x14, 0(sp)
fcvt.d.l f19, x13, dyn
csrrs x13, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x16, rup
csrrs x16, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x20, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f19, f18, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
xor x18, x14, x19
fsqrt.d f17, f18, rne
csrrs x16, fflags, x0
fcvt.d.l f15, x18, rdn
csrrs x19, fflags, x0
fmsub.s f15, f20, f18, f18, dyn
csrrs x15, fflags, x0
c.lui x18, 0xb
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x17, x19, x16
li x11, 2415919054
sw x20, 7(x11)
xor x18, x18, x14
addi x15, x16, 1859
li x20, 1 # SDModel boundary_value: integer boundary operand
sraw x19, x20, x17
li x12, 2415919052
ld x18, 10(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f13, f15, f13, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fminm.d f19, f16, f14
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x18, x18, (x11)
fmaxm.d f16, f13, f17
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x18, f17, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
andi x19, x18, 503
sllw x14, x19, x15
fle.d x19, f15, f14
csrrs x19, fflags, x0
fminm.d f15, f14, f15
csrrs x15, fflags, x0
div x14, x13, x20
clz x20, x13
c.lui x17, 0x1b
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.rl x13, x13, (x12)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x15, x14, x15
fadd.d f17, f18, f17, rdn
csrrs x16, fflags, x0
srl x14, x19, x18
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x16, 16(sp)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x20, x15, (x10)
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srli x14, 10
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltiu x17, x18, -1342
li x19, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x19, x18
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.aq x15, x16, (x10)
li x11, 2415919068
amomaxu.d.aqrl x17, x14, (x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f18, f15, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fle.s x16, f18, f15
csrrs x16, fflags, x0
csrrwi x14, dscratch0, 13
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x16, x18
fmaxm.d f20, f14, f16
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
srl x13, x14, x18
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f13, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmax.s f18, f19, f15
csrrs x17, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x19, x20, x14
fence.i
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x20, x19, x18
fclass.d x15, f20
csrrs x14, fflags, x0
li x11, 2415919050
sw x18, 4(x11)
li x8, 2415919047
c.ld x13, 16(x8)
fcvt.wu.s x18, f18, rtz
csrrs x15, fflags, x0
li x9, 2415919052
amominu.w.rl x17, x14, (x9)
li x9, 2415919037
lb x19, 16(x9)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x15, x13, 18
froundnx.s f17, f19, rdn
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
feq.s x20, f18, f13
csrrs x14, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
maxu x20, x18, x19
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x18, x13, 58
sraiw x15, x19, 15
li x10, 2415919060
li x19, 0 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x19, x13, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.d x18, f16, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f13, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fsub.d f15, f20, f14, dyn
csrrs x17, fflags, x0
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x19, 4(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 343579628 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f13, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fminm.s f16, f15, f16
csrrs x19, fflags, x0
bset x14, x17, x15
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x13, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x16, f19, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x18, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
c.and x13, x13
li x8, 2415919067
c.lw x15, 8(x8)
fadd.d f16, f16, f19, rne
csrrs x19, fflags, x0
binvi x20, x16, 15
csrrsi x17, dpc, 3
minu x20, x18, x18
li x15, 0 # SDModel boundary_value: integer boundary operand
bclri x15, x15, 45
fmv.d.x f18, x17
csrrs x18, fflags, x0
c.xor x13, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f18, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x18, x17, 11
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x17, x13
slt x14, x18, x16
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x14, 24
c.sub x15, x14
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
slliw x17, x20, 23
srlw x18, x13, x18
li x11, 2415919038
fld f18, 13(x11)
csrrs x19, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x13, x16
fcvt.d.lu f15, x20, rup
csrrs x19, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x16, x16, x13
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x13, x14, x13
fnmsub.s f13, f14, f19, f18, rmm
csrrs x20, fflags, x0
fmul.s f14, f19, f19, rtz
csrrs x20, fflags, x0
li x10, 2415919065
amoadd.w.aq x14, x20, (x10)
binv x19, x18, x20
li x12, 2415919043
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x14, x14, (x12)
slti x20, x16, -48
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f14, f17, f13, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
slt x17, x16, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fround.d f19, f20, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919035
c.sw x15, 12(x10)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x15
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.d x13, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fround.d f19, f17, dyn
csrrs x18, fflags, x0
fsub.s f16, f13, f14, rmm
csrrs x14, fflags, x0
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f17, 12(x8)
csrrs x17, fflags, x0
cpop x17, x18
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x16, x13, x14
or x14, x20, x16
fence.tso
fclass.s x15, f17
csrrs x20, fflags, x0
li x11, 2415919018 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 15(x11)
csrrs x16, fflags, x0
fltq.d x17, f15, f15
csrrs x15, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x13, rdn
csrrs x16, fflags, x0
feq.s x19, f20, f13
csrrs x18, fflags, x0
csrrci x14, fcsr, 10
c.sub x14, x15
fence.tso
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraw x16, x14, x18
sub x18, x16, x16
or x15, x16, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f16, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
maxu x13, x20, x15
fmul.d f13, f18, f19, dyn
csrrs x17, fflags, x0
c.ebreak
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f13, 0(x8)
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.subw x13, x14
c.and x15, x15
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x18, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
minu x15, x15, x16
srlw x18, x15, x16
div x16, x17, x18
sh2add.uw x16, x20, x18
fmsub.d f14, f20, f17, f17, dyn
csrrs x19, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x18, x14
li x11, 2415919068
fsw f19, 7(x11)
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
srliw x18, x13, 12
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmaxm.s f15, f18, f18
csrrs x16, fflags, x0
fltq.d x15, f15, f19
csrrs x16, fflags, x0
fmaxm.s f18, f17, f18
csrrs x15, fflags, x0
c.nop
c.addi x19, -19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f15, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fnmadd.d f16, f14, f14, f19, rup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f16, f13, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
sll x17, x14, x13
mulhu x20, x18, x16
fsgnjx.s f19, f17, f18
csrrs x13, fflags, x0
addiw x13, x17, 779
mulhsu x14, x14, x20
fence ir, iw
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
addi x17, x14, -299
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f19, f19, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.subw x14, x13
li x11, 2415919019 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x13, 14(x11)
li x8, 2415919039
fld f15, 14(x8)
csrrs x13, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
slti x15, x13, -964
bseti x15, x19, 0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add.uw x16, x15, x18
li x16, -1 # SDModel boundary_value: integer boundary operand
mulhu x19, x16, x15
fence.i
li x9, 2415919033
amoswap.w.aqrl x16, x14, (x9)
fltq.d x15, f20, f19
csrrs x20, fflags, x0
feq.s x17, f19, f14
csrrs x13, fflags, x0
slt x14, x16, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f16, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f14, 13(x12)
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 5081708888468368068 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1761008637548022380 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f20, f19, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fcvt.d.lu f20, x17, rup
csrrs x18, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f13, f15, f17, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
bclr x16, x14, x14
li x15, -1 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
zext.h x19, x14
li x11, 2415919062
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amominu.d.aqrl x20, x13, (x11)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.ebreak
slti x18, x19, 666
max x16, x20, x15
fdiv.d f13, f20, f14, rmm
csrrs x14, fflags, x0
fmsub.d f14, f20, f17, f17, dyn
csrrs x16, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d.rl x13, x14, (x8)
add.uw x20, x14, x17
fence.i
minu x19, x15, x20
li x10, 2415919036
amominu.w.aq x19, x18, (x10)
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
minu x19, x19, x18
li x18, 1 # SDModel boundary_value: integer boundary operand
srli x20, x18, 55
fnmsub.s f18, f14, f16, f19, rtz
csrrs x15, fflags, x0
fsgnjn.s f15, f18, f17
csrrs x19, fflags, x0
fnmsub.d f17, f16, f18, f18, rne
csrrs x17, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
bseti x19, x15, 23
fmsub.d f19, f16, f14, f17, rmm
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.s f14, f19, f14, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x20, x19, -1768
li x18, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x18, dyn
csrrs x16, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x19, rup
csrrs x20, fflags, x0
mulh x19, x15, x20
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f15, f14, f19, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
feq.s x17, f19, f19
csrrs x19, fflags, x0
li x9, 2415919053
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x17, x20, (x9)
remu x14, x17, x19
c.sub x13, x14
li x11, 2415919066
fld f14, 1(x11)
csrrs x16, fflags, x0
binv x16, x14, x16
fmv.d.x f14, x19
csrrs x20, fflags, x0
fround.s f15, f13, rtz
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
mul x15, x13, x20
c.srli x13, 16
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addiw x15, -17
li x8, 2415919037
amomax.d.rl x18, x20, (x8)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f19, x15, rdn
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x14, 17
sra x20, x17, x18
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x14, x15, x15
orc.b x16, x13
fltq.s x16, f15, f19
csrrs x14, fflags, x0
sh1add x19, x13, x19
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 8(x8)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x13, x17, x17
li x9, 2415919036
lw x18, 14(x9)
fcvt.d.s f19, f20
csrrs x18, fflags, x0
xori x13, x14, -412
li x15, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x15, x20
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
srl x14, x15, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x17, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
or x18, x14, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
c.srai x14, 38
sltiu x19, x15, -526
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclri x13, x18, 32
li x14, 0 # SDModel boundary_value: integer boundary operand
subw x14, x14, x13
c.addiw x17, 14
li x11, 2415919059
li x20, 0 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x20, x14, (x11)
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x20, 16(sp)
fle.s x14, f20, f18
csrrs x14, fflags, x0
fence.i
li x15, -1 # SDModel boundary_value: integer boundary operand
sltu x14, x15, x16
li x8, 2415919040
c.ld x15, 16(x8)
li x16, -1 # SDModel boundary_value: integer boundary operand
min x20, x16, x16
li x14, -1 # SDModel boundary_value: integer boundary operand
sltiu x19, x14, -1330
divuw x20, x20, x16
li x18, -4478379257993567088
li x18, -1 # SDModel boundary_value: integer boundary operand
csrrc x20, time, x18
li x11, 2415919034
amomin.w.rl x14, x20, (x11)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 0(x12)
li x18, 0 # SDModel boundary_value: integer boundary operand
cpop x20, x18
fcvt.lu.d x16, f13, rdn
csrrs x13, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x13, x13
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x18, 4(sp)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x19, x17, (x12)
li x2, 2415919060
c.sdsp x13, 0(sp)
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
srli x18, x18, 18
fence.i
addw x20, x19, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f17, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fltq.s x15, f17, f20
csrrs x16, fflags, x0
fence.i
li x12, 2415919051
lh x16, 12(x12)
maxu x19, x15, x13
fence.i
mulw x15, x14, x16
li x12, 2415919064
lw x13, 1(x12)
fsub.d f17, f19, f18, rup
csrrs x17, fflags, x0
csrrci x20, fcsr, 30
addi x13, x13, -861
fcvt.lu.d x20, f19, rup
csrrs x16, fflags, x0
lui x16, 233472
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f13, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fclass.d x18, f18
csrrs x15, fflags, x0
li x10, 2415919061
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x18, x19, (x10)
slt x19, x15, x18
li x14, 0 # SDModel boundary_value: integer boundary operand
cpopw x15, x14
li x15, 0 # SDModel boundary_value: integer boundary operand
minu x18, x15, x14
feq.s x17, f15, f19
csrrs x17, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
bclr x19, x16, x14
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f15, f16, f18, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x16, x14
ori x14, x14, -278
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f17, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
addw x14, x17, x14
li x18, 0 # SDModel boundary_value: integer boundary operand
ori x18, x18, 1140
li x13, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x14, x13, x14
li x8, 2415919060
lbu x16, 6(x8)
c.ebreak
fminm.s f18, f20, f14
csrrs x15, fflags, x0
c.sub x13, x13
c.ebreak
li x12, 2415919038
amoxor.w x18, x20, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f17, f17, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919048
ld x13, 16(x12)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x18, x16, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 522234970 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 3185935722 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f16, f18, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
binv x19, x17, x16
cpopw x13, x15
li x9, 2415919037
sb x17, 11(x9)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x17, x19, (x12)
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f18, f20, f14, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.li x15, -24
fli.s f18, 1.5
csrrs x13, fflags, x0
fence ir, iorw
li x18, 1 # SDModel boundary_value: integer boundary operand
slliw x17, x18, 6
fleq.s x13, f20, f13
csrrs x15, fflags, x0
fltq.s x18, f16, f19
csrrs x20, fflags, x0
fli.s f13, 0x1.0p-4
csrrs x17, fflags, x0
mulw x19, x14, x20
sltiu x15, x19, 437
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x15, x16, x18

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