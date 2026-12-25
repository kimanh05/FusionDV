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
li x13, 0x4541f83a3616200
li x14, 0xef8b275d78e1aa0a
li x15, 0x38734699e3107c3a
li x16, 0xff40ea4895e5cf6c
li x17, 0xbed58f381589c3f1
li x18, 0x81bb35ffe8909e77
li x19, 0x53dbee73bcc4f95a
li x20, 0xbe70f94b88534f56
li x8, 0xbb3b4a82cf8a037f
fmv.d.x f13, x8
li x8, 0x8f9cbd0b0e615736
fmv.d.x f14, x8
li x8, 0x48371d573177618a
fmv.d.x f15, x8
li x8, 0xc9803233b0f2f362
fmv.d.x f16, x8
li x8, 0x6f5713c3fc48054e
fmv.d.x f17, x8
li x8, 0x2c391300ec417b22
fmv.d.x f18, x8
li x8, 0x29a57be80b590124
fmv.d.x f19, x8
li x8, 0x70230409b406f476
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6379668c929afd5e
sd x10, 0(x9)
li x10, 0x25489acbec2f7615
sd x10, 8(x9)
li x10, 0x6c1d2156a6cbd1fd
sd x10, 16(x9)
li x10, 0x893d87bbdaccf50d
sd x10, 24(x9)
li x10, 0xd0f62059a7eb3ac4
sd x10, 32(x9)
li x10, 0x31dc8b1f2fe718df
sd x10, 40(x9)
li x10, 0x9ef66c40b7af099d
sd x10, 48(x9)
li x10, 0x317e281ebe5d0f23
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x19, x14, x19
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x18, rtz
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 231461320 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 2546496094 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f14, f13, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
sra x19, x18, x20
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x17, x13, x16
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x15, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
div x15, x20, x19
li x20, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f13, x20, dyn
csrrs x13, fflags, x0
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x20, 5(x9)
li x16, 1 # SDModel boundary_value: integer boundary operand
cpopw x19, x16
li x14, 0 # SDModel boundary_value: integer boundary operand
cpopw x19, x14
li x17, 1 # SDModel boundary_value: integer boundary operand
srliw x16, x17, 27
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.d f15, f17, f18, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x14, 12(x12)
fle.d x14, f17, f17
csrrs x13, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x13, x14
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x19, x18, x18
li x13, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f13, x13
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x18, x13, (x10)
fnmsub.d f17, f14, f14, f20, rne
csrrs x13, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.rl x20, x14, (x9)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f19, f18, f19, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f19, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x17, x20, x13
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x20, x17, x16
li x16, 1 # SDModel boundary_value: integer boundary operand
srai x13, x16, 32
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x20, x16
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srai x16, x13, 62
li x18, -1 # SDModel boundary_value: integer boundary operand
bext x18, x18, x16
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x19, rne
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f14, f17, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f15, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x13, x19
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
bclr x17, x13, x20
c.li x15, 3
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f18, f16, f14, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x20, x17
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x13, x15, (x11)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srli x13, x18, 11
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x13, x19, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f17, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fli.s f19, 1.5
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f17, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x18, x14, 18
fminm.d f16, f18, f17
csrrs x17, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x17, x14, x14
fsub.s f13, f15, f15, dyn
csrrs x19, fflags, x0
fli.s f18, inf
csrrs x13, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w x19, x19, (x8)
fmin.d f18, f18, f18
csrrs x15, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f18, f17, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
sra x20, x20, x16
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srlw x17, x20, x19
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f17, f13, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x20, x19, x16
li x12, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x13, 1(x12)
li x20, 1 # SDModel boundary_value: integer boundary operand
c.mv x17, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f14, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.h x17, x19
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f17, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
srai x18, x16, 24
fli.s f15, 1.75
csrrs x19, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x14, x19, 1880
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f16, x15, dyn
csrrs x14, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
addw x14, x19, x18
fli.d f16, nan
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x13, dyn
csrrs x17, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.l f13, x15, dyn
csrrs x20, fflags, x0
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f19, 2(x10)
csrrs x19, fflags, x0
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x14, 3(x11)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x12, 2415919047
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x15, x15, (x12)
feq.d x13, f16, f16
csrrs x16, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x19, x14, -1248
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x18, x18, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f17, f20, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slli x17, x20, 53
fleq.d x20, f15, f18
csrrs x17, fflags, x0
fnmadd.s f13, f14, f14, f15, rup
csrrs x15, fflags, x0
lui x18, 823296
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x19, x19, x20
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f20, x16
csrrs x18, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x17
csrrs x20, fflags, x0
fence.i
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f18, 1(x12)
csrrs x17, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 0(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fli.s f13, 1.0
csrrs x18, fflags, x0
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 4(x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x16, x14, (x11)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x16
csrrs x18, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
max x18, x17, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f13, f14, f13, f16, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x13, 12(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f17, f18, f13, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x18, x16, (x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f17, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x16, rup
csrrs x15, fflags, x0
li x9, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 2(x9)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x15, x14, x16
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
mulhu x19, x15, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f13, f19, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x14, x18, (x10)
fence.i
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x13, 12(x11)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
slli x17, x16, 9
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x17
csrrs x15, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
bset x13, x17, x18
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x18, x20, x15
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f15, 7(x12)
csrrs x15, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.srai x14, 9
li x15, -1 # SDModel boundary_value: integer boundary operand
c.mv x13, x15
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x19
csrrs x19, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x19, f16, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x13
csrrs x14, fflags, x0
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 12(x8)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slti x20, x19, -1985
li x16, -1 # SDModel boundary_value: integer boundary operand
xor x20, x16, x15
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x19, x15, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f17, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
addiw x13, x14, 1936
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.aq x15, x13, (x12)
li x17, -1 # SDModel boundary_value: integer boundary operand
or x16, x17, x19
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x15, x15, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f20, f17, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 8(x8)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x13, x14
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x14, -27
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x14, 13(x11)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f16, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.d f18, f14, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x16, x19
li x18, 1 # SDModel boundary_value: integer boundary operand
bext x17, x18, x14
li x11, 2415919031 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f15, 2(x11)
csrrs x17, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
zext.h x14, x18
li x13, 0 # SDModel exception_trigger: divide-by-zero operand
divw x18, x15, x13
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x15, x13, 3
li x20, -1978398464280324383
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
csrrc x15, dscratch1, x20
li x18, 1 # SDModel boundary_value: integer boundary operand
ctzw x14, x18
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.or x13, x15
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x17, x14
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.add x14, x16
li x17, 0 # SDModel boundary_value: integer boundary operand
srli x20, x17, 52
li x16, 0 # SDModel boundary_value: integer boundary operand
c.mv x14, x16
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x17
csrrs x13, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 0(x9)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x13, rup
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
slti x20, x15, -123
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.d f15, f20, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x19, 12(x9)
c.ebreak
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
zext.h x19, x19
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x18, x16, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f14, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.d f14, f14, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f20, f15, f19, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
subw x15, x16, x15
fence.i
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add x15, x18, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f16, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divu x18, x20, x18
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x20, rne
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x20, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
maxu x14, x17, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f16, f19, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f18, f19, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x18, rup
csrrs x19, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x15, rne
csrrs x14, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x16
csrrs x20, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x16
csrrs x17, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
cpopw x18, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f16, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x13, x13, 55
li x16, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x13, x16, x14
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x16, x18
li x8, 2415919045
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x14, x20, (x8)
li x13, 0 # SDModel boundary_value: integer boundary operand
xor x20, x13, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x14, f13, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
srl x15, x20, x20
li x20, -1 # SDModel boundary_value: integer boundary operand
c.slli x20, 44
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x14, 3(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x20, f20, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.slli x14, 34
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f16, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f17, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.add x16, x13
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x17, x20, x20
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.l f18, x14, rup
csrrs x13, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
xori x20, x15, 1459
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x14, x17, x16
fli.d f14, 1.5
csrrs x18, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x14, x20, (x12)
fleq.s x17, f14, f19
csrrs x19, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
div x19, x13, x20
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x14, x17, 20
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x15, 8(sp)
fleq.s x13, f20, f13
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fle.s x14, f20, f20
csrrs x17, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w x16, x15, (x10)
fleq.d x20, f18, f19
csrrs x14, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x13, x15, 32
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sub x13, x16, x14
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
binvi x16, x18, 16
li x12, 2415919019 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x13, 14(x12)
li x11, 2415919051
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x20, x19, (x11)
li x17, 1 # SDModel boundary_value: integer boundary operand
fmv.w.x f18, x17
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f15, f20, f16, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x14, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.rl x19, x15, (x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.s f14, f15, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f13, f18, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x15, 0 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add.uw x15, x18, x18
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divu x20, x19, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f15, f15, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 8(x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f17, f20, f13, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x14
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x17, x16, (x9)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w x16, x18, (x8)
li x13, 1 # SDModel boundary_value: integer boundary operand
c.andi x13, 12
li x10, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x19, 13(x10)
fli.d f13, 0.375
csrrs x15, fflags, x0
fmaxm.d f16, f13, f20
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f20, f16, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f19, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f20, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x14, x14
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x17, x15, x20
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f19, f15, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x13, x17, (x9)
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x17, 1(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f18, f13, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
mulhsu x16, x16, x18
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x19, x19, x15
c.nop
li x14, 0 # SDModel boundary_value: integer boundary operand
xor x16, x14, x19
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x14, x18, 967
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f16, x15
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f14, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.slli x14, 45
li x15, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f16, x15, rdn
csrrs x18, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
mulw x17, x17, x16
fleq.d x19, f19, f19
csrrs x14, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x14, x20, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f15, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, 4
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrc x13, fcsr, x17
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
and x15, x15, x14
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
divu x19, x14, x14
li x16, -1 # SDModel boundary_value: integer boundary operand
clz x18, x16
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x13, x15, (x9)
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x14, 16(x12)
li x10, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x18, 13(x10)
li x20, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x20, dyn
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x14, x15, x13
li x14, 1 # SDModel boundary_value: integer boundary operand
c.slli x14, 40
li x9, 2415919030 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x13, 3(x9)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
addiw x18, x19, -1283
fsub.d f19, f17, f17, dyn
csrrs x15, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
srli x16, x19, 12
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
subw x13, x17, x17
li x15, 1
li x15, 1 # SDModel boundary_value: integer boundary operand
csrrc x20, fflags, x15
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x20, x19, 10
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f20, f15 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f13, f13, f17, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmaxm.d f16, f19, f20
csrrs x19, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x13, 0(sp)
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add x15, x14, x17
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f13, f19, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f17, f13, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -6698626871407248410 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, -8503592137016480026 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmul.d f19, f13, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f15, f17, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f13, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x19, x16, x16
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpopw x19, x19
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.aq x14, x13, (x9)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
and x16, x18, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fleq.s x17, f18, f16
csrrs x17, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
and x19, x17, x15
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w x16, x17, (x12)
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sub x16, x17, x18
li x14, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x14, x14, x14
li x13, 1 # SDModel boundary_value: integer boundary operand
c.andi x13, 1
li x14, 1 # SDModel boundary_value: integer boundary operand
max x18, x14, x15
li x17, 0 # SDModel boundary_value: integer boundary operand
and x16, x17, x17
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x17, x17, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f18, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x15, x14, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 16(x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x14, f19, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x19, x20
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x15, 16(x12)
c.ebreak
li x19, 0 # SDModel boundary_value: integer boundary operand
and x18, x19, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f18, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x15, 1 # SDModel boundary_value: integer boundary operand
bset x17, x15, x13
fence.i
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 0(x10)
fminm.s f14, f15, f17
csrrs x14, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
bseti x15, x15, 49
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add x18, x16, x18
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f14, 8(x8)
csrrs x17, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x16, x20, (x10)
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f14, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x13, x17, x16
feq.d x15, f15, f15
csrrs x13, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f14, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x17, x20, 38
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
mulhsu x15, x20, x13
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x13
csrrs x15, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x18
csrrs x15, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
andi x14, x14, 1284
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
orc.b x15, x16
fence.i
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x15, x18, x19
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f16, f18, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x19, 13(x8)
fence ow, orw
li x8, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 15(x8)
li x20, 0 # SDModel boundary_value: integer boundary operand
and x20, x20, x17
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bext x17, x16, x18
fminm.d f17, f15, f17
csrrs x14, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
srliw x20, x14, 22
fence.i
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
ori x16, x13, -1652
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.mv x16, x14
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x17, x17, x14
li x15, 5645079284575216078
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrc x17, mscratch, x15
li x17, 8478226045110281687
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x16, mtval2, x17
li x14, 0 # SDModel boundary_value: integer boundary operand
bexti x15, x14, 38
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f13, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
sltu x15, x20, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f19, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x13, x20, x14
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
xor x18, x17, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 3900901102119650140 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4513189918891969621 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f14, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x18, x20, (x9)
li x8, 2415919027 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x19, 6(x8)
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x19, x13, x17
li x14, -1 # SDModel boundary_value: integer boundary operand
srlw x17, x14, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f18, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x15, x14, 55
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x19, x20, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x13, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x17, x18, (x10)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f15, f20, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f15, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x13
csrrs x13, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x14, x14
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f19, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
orc.b x18, x15
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x19, x18, x14
li x20, 0 # SDModel boundary_value: integer boundary operand
zext.h x17, x20
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
sllw x14, x20, x15
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f20, f16, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.h x19, x13
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x18, dyn
csrrs x19, fflags, x0
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x20, 2(x12)
li x2, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x19, 4(sp)
li x13, 1 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
li x15, -1 # SDModel boundary_value: integer boundary operand
clz x13, x15
fltq.d x17, f17, f17
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f17, f18, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x14, x14
li x13, -1 # SDModel boundary_value: integer boundary operand
c.slli x13, 7
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 8(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x15, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x20, x15, x16
fence.i
li x13, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x13, x20
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3271065004 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1694740423 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmul.s f15, f19, f17, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
fleq.s x13, f18, f18
csrrs x20, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.slli x14, 32
li x9, 2415919071
li x17, -1 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x17, x15, (x9)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srli x20, x14, 39
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x18, 14(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x20, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x17, x13, x16
li x19, 1 # SDModel boundary_value: integer boundary operand
and x18, x19, x18
li x13, -1 # SDModel boundary_value: integer boundary operand
mulw x16, x13, x19
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x14, x17, x20
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d.aq x16, x18, (x9)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.andi x14, 2
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f20, f20, f18, f19, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 15(x8)
fence.i
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmax.s f14, f14, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
sraw x19, x15, x15
li x13, 0 # SDModel boundary_value: integer boundary operand
c.addw x15, x13
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
bclr x19, x19, x17
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x13, x16
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srl x15, x20, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x15, f15 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x16, 9(x12)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.w f20, x16
csrrs x17, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slli.uw x19, x20, 25
li x14, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x14, x13
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 16(x10)
li x12, 2415919066
li x13, 1 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x13, x16, (x12)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d x18, x17, (x11)
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x16, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f16, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.tso
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x20, x16
fltq.d x19, f15, f14
csrrs x13, fflags, x0
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
slli x16, x19, 22
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x14, f18, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.tso
fmaxm.s f16, f18, f19
csrrs x15, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f14, x14, rup
csrrs x19, fflags, x0
fence.i
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d x15, x15, (x10)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
cpop x19, x20
li x8, 2415919060
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
amomaxu.d.aqrl x18, x18, (x8)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoand.w.rl x18, x18, (x10)
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x20, 16(sp)
fence.i
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x15, dyn
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f16, f20, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
bseti x19, x18, 25
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x14, x18, 4
li x14, 0 # SDModel boundary_value: integer boundary operand
mul x19, x14, x13
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srliw x19, x18, 11
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f16, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x16, x20, (x11)
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f14, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f13, f17 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x14, dyn
csrrs x20, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
addw x20, x14, x20
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 16(sp)
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x15, x15
li x17, 0 # SDModel boundary_value: integer boundary operand
srliw x16, x17, 17
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w x20, x13, (x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f20, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
srliw x18, x16, 12
li x8, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x15, 8(x8)
li x16, 0 # SDModel boundary_value: integer boundary operand
bseti x14, x16, 18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f13, f14, f15 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x17, dyn
csrrs x15, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
ctzw x14, x20
li x9, 2415919043
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x20, x19, (x9)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.aq x16, x19, (x10)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x14, x15
li x9, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x15, 7(x9)
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
addi x18, x17, 1990
fence.i
li x9, 2415919051
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x15, x13, (x9)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f15, f13, f14, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f20, f15, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x13, x16
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x15, 44
li x12, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 12(x12)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
clz x15, x16
fmsub.d f19, f17, f17, f13, rtz
csrrs x13, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x13, x18, x18
li x13, 0 # SDModel boundary_value: integer boundary operand
cpopw x17, x13
fnmadd.s f13, f19, f19, f17, rne
csrrs x16, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
mulhu x19, x14, x17
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x17, x17, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f17, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
subw x15, x14, x16
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x13, x18, x20
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.d x15, f16, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x16, x13
fmadd.d f13, f18, f18, f15, dyn
csrrs x20, fflags, x0
fleq.d x13, f19, f20
csrrs x16, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x15, 36
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
add.uw x14, x16, x20
li x12, 2415919054
li x18, 1 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x18, x20, (x12)
fence.i
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x14, x19, x17
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f16, f18, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1598542507 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.s f18, f20, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f15, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f18, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
srli x17, x19, 28
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x16, x15
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d.aq x16, x14, (x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f17, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmax.d f17, f16, f16
csrrs x19, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x18, 16(sp)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x13, x19, x18
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.andi x14, 21
li x2, 1 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.aq x18, x14, (x10)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x20, x19, (x10)
fltq.d x15, f15, f15
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f17, f16, f15, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fli.s f19, 2.0
csrrs x18, fflags, x0
fence.tso
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addi x20, x19, 2016
li x12, 2415919046
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x17, x19, (x12)
li x13, -1 # SDModel boundary_value: integer boundary operand
xori x13, x13, 1837
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f17, f20 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x15, x15
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srai x14, 42
li x9, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f14, 8(x9)
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f19, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x19, 16(sp)
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x13, 12(sp)
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sltu x17, x20, x14
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f15, f15, f17, f20, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f19, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi x17, 27
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f18, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x19, f17, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x19, x13, x20
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.rl x15, x15, (x12)
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
cpop x20, x17
li x11, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x19, 10(x11)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x17, x16
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
rem x16, x14, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x16, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x18, 0 # SDModel boundary_value: integer boundary operand
mulh x18, x18, x18
li x15, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f15, x15
csrrs x16, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x19, x14, x17
li x16, 1 # SDModel boundary_value: integer boundary operand
add x15, x16, x13
li x20, -1 # SDModel boundary_value: integer boundary operand
sraw x17, x20, x19
li x2, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
bext x18, x18, x16
li x12, 2415919023 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 9(x12)
fence.i
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
max x15, x13, x13
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x20, 15(x9)
fltq.d x17, f14, f16
csrrs x15, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f14, 16(x12)
csrrs x15, fflags, x0
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
bext x18, x19, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x15, x16, -11
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add.uw x20, x13, x15
fsgnjn.s f17, f17, f17
csrrs x17, fflags, x0
fmul.s f17, f15, f15, rmm
csrrs x14, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
minu x15, x14, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
fli.d f16, 0.875
csrrs x13, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d x17, x18, (x8)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f18, f20, f14, f20, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
li x8, 2415919033
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x20, x17, (x8)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f14, f13 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x18, x20, 19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f15, f13 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomaxu.w.aq x13, x17, (x11)
li x19, 0 # SDModel boundary_value: integer boundary operand
sraw x14, x19, x19
li x11, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x13, 13(x11)
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x19, rup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f13, f20, f17, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x13, x15, x14
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x15, x14
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x15, x13, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f17, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fdiv.d f17, f15, f15, dyn
csrrs x14, fflags, x0
lui x18, 856064
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x17
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f20, f16 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x14, 0(x8)
li x20, -1 # SDModel boundary_value: integer boundary operand
srliw x20, x20, 27
fli.s f20, 4.0
csrrs x14, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x17, x14, x15
li x9, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 4(x9)
li x10, 2415919072
li x19, -1 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x19, x14, (x10)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f18, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x18, x15, x15
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x17, x18
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x15, x15, (x12)
li x9, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f16, 1(x9)
csrrs x18, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x15, x16, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f17, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x16, f18, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.nop
fminm.d f18, f16, f16
csrrs x15, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x13, x18
fadd.s f18, f20, f20, rne
csrrs x18, fflags, x0
fence.i
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraiw x13, x14, 24
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x19, 0(sp)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoxor.w.rl x17, x14, (x8)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x16, x20, (x10)
li x2, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x19, 4(sp)
fmaxm.s f15, f16, f16
csrrs x17, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x16, x17, x16
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
addiw x19, x15, -1996
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binv x20, x19, x13
li x15, 1 # SDModel boundary_value: integer boundary operand
srai x16, x15, 14
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add x15, x18, x16
fltq.d x17, f17, f17
csrrs x15, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x13, x17, (x8)
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclr x20, x17, x15
li x13, 0 # SDModel boundary_value: integer boundary operand
c.addiw x13, -4
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f19, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lh x20, 10(x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
slt x17, x13, x13
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.mv x18, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sltu x20, x13, x16
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f18, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x20, f16, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.s f20, f14, f18, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
fnmsub.s f13, f15, f16, f16, dyn
csrrs x19, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctzw x18, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f19, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
fminm.s f15, f17, f15
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x13, x16
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slliw x20, x18, 10
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
ori x17, x17, 1741
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sh1add x13, x14, x15
fence or, iow
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.rl x13, x13, (x12)
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x13, 1
csrrci x16, dcsr, 29
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
max x19, x14, x19
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.d x19, f19, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x14, x14, (x10)
li x14, -1 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x15, x17
li x9, 2415919066
li x17, 1 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x17, x15, (x9)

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