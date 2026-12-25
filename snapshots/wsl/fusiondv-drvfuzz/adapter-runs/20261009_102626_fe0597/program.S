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
li x13, 0x7c650b39f0c5b433
li x14, 0x3e3ce5d23452dddf
li x15, 0xdc6a1c78e374970
li x16, 0x75b28538396add5f
li x17, 0x1e192ff522d39328
li x18, 0xbb0998ac99298f62
li x19, 0xc6d951b2f1371125
li x20, 0x29fcb382d818acce
li x8, 0x3b1ba27cb9387cbf
fmv.d.x f13, x8
li x8, 0x946f32ede7f87fe0
fmv.d.x f14, x8
li x8, 0x56d5e43ffbf3f883
fmv.d.x f15, x8
li x8, 0xde06654696cdc901
fmv.d.x f16, x8
li x8, 0x87bf081d8ab7614b
fmv.d.x f17, x8
li x8, 0xf720f87f9cab41ac
fmv.d.x f18, x8
li x8, 0x477315ccd6a3db58
fmv.d.x f19, x8
li x8, 0x9afccb40430917ff
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x258b9747a26edafb
sd x10, 0(x9)
li x10, 0xf7e9e1cd636aa1d8
sd x10, 8(x9)
li x10, 0xfb4cfa1f87dba7a6
sd x10, 16(x9)
li x10, 0xb27dc98a43870675
sd x10, 24(x9)
li x10, 0x782521be85df7d62
sd x10, 32(x9)
li x10, 0x3e1912a3988eb7dc
sd x10, 40(x9)
li x10, 0xf60882f6daf8bafd
sd x10, 48(x9)
li x10, 0xb11536a973bbad8d
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f15, x17
csrrs x16, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x15, f17, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.and x13, x13
li x20, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x20, x17
fminm.d f13, f15, f17
csrrs x19, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binvi x16, x18, 51
li x11, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 3(x11)
fleq.d x17, f17, f14
csrrs x15, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sext.b x19, x19
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulh x13, x19, x20
li x13, 1 # SDModel boundary_value: integer boundary operand
bclr x15, x13, x13
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f18, f18, f15, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f18, x19, dyn
csrrs x13, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w x13, x19, (x8)
li x20, 0 # SDModel boundary_value: integer boundary operand
clzw x19, x20
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltu x13, x15, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f18, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
fence.i
li x18, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f18, x18, rtz
csrrs x19, fflags, x0
fence.i
li x20, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x20, x16
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x20, x16
fminm.s f14, f19, f17
csrrs x20, fflags, x0
fleq.d x15, f15, f13
csrrs x13, fflags, x0
li x8, 2415919019 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f19, 14(x8)
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sraiw x15, x13, 0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w x18, x14, (x8)
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x15, 7(x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f13, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bexti x13, x20, 27
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x14, x18, x19
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 8(x11)
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f13, f16, f13, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x11, 2415919068
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x16, x17, (x11)
li x17, -1 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x17, x13
li x13, 0 # SDModel boundary_value: integer boundary operand
and x16, x13, x16
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
xor x18, x13, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.s f13, f13, f14, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 2
li x19, 0 # SDModel boundary_value: integer boundary operand
csrrc x19, frm, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f16, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x18, f16, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
orc.b x14, x20
li x9, 2415919057
li x19, 1 # SDModel boundary_value: integer boundary operand
amominu.w.aqrl x19, x15, (x9)
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f19, f16, f20, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f15, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x15, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
addw x13, x15, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x13, f16, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x13, 30
fmadd.s f18, f20, f19, f19, rne
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f17, f20, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x20, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x15, f16, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.srli x14, 12
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhsu x20, x19, x19
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
add x16, x19, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f16, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x18, x15, (x10)
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x17, 15(x9)
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x20, 2(x12)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bset x14, x20, x17
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
subw x20, x13, x15
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x15, x16, (x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.d f13, f18, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
fnmsub.d f13, f19, f15, f15, rdn
csrrs x16, fflags, x0
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x16, 12(x11)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x17
csrrs x14, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
srlw x19, x20, x14
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
srl x16, x20, x19
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
ctz x18, x16
li x19, -1 # SDModel boundary_value: integer boundary operand
mulh x18, x19, x17
li x9, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x19, 14(x9)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f15, f16, f18, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.b x20, x18
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x18, 16(x9)
li x8, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 12(x8)
csrrs x19, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
maxu x13, x13, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x10, 2415919030 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x20, 2(x10)
li x17, -1 # SDModel boundary_value: integer boundary operand
addi x20, x17, 1899
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sd x13, 8(x10)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.rl x14, x19, (x12)
fminm.d f13, f20, f14
csrrs x19, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x13, x16, 31
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lwsp x14, 12(sp)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoor.d.rl x20, x15, (x11)
fltq.s x15, f17, f13
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.d f18, f19, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 0(sp)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x16, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
and x19, x15, x15
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
clz x19, x18
li x17, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x17
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f16, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
clz x16, x17
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
bclri x14, x17, 32
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x13, x13
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f16, f18, f13, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.mv x14, x14
fence.i
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d.rl x14, x16, (x10)
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srai x13, 18
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x14, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f19, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f20, f19, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f14, f19, f14, f17, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f20, f15, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x20, 0(x12)
li x13, 0 # SDModel boundary_value: integer boundary operand
clzw x16, x13
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
cpopw x19, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x16, f16, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919055
li x15, -1 # SDModel boundary_value: integer boundary operand
amomin.w.aqrl x15, x14, (x8)
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomin.d x18, x14, (x12)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 3316158395 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 3108440262 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f15, f15, f13, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x19, x15, (x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f18, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrsi x16, dpc, 17
li x13, 0 # SDModel boundary_value: integer boundary operand
c.and x14, x13
li x14, -1 # SDModel boundary_value: integer boundary operand
sll x17, x14, x18
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x16, x14
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f20, f16, rmm # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 13(x8)
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x14, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f17, f16, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
or x17, x14, x16
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f16, x13, rne
csrrs x20, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
c.addiw x16, 9
li x17, -1 # SDModel boundary_value: integer boundary operand
mulhsu x17, x17, x14
c.ebreak
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x13, x16
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f18, f14, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f17, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x9, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x15, 15(x9)
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
slt x18, x20, x20
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 12(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x16, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrsi x20, dcsr, 27
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f19, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x14, x18
fence.i
fleq.d x19, f15, f13
csrrs x18, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sh2add.uw x17, x18, x15
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addi x16, x13, 594
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f17, f16 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 12(x8)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f14, f19, f20, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f18, f20, f18, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919031 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x19, 1(x8)
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x18, x14, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x15, 3
li x20, 0 # SDModel boundary_value: integer boundary operand
sra x15, x20, x15
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 8(x9)
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 4(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f18, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f18, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f14, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x18, x18, x20
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x16, x14
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 16(x9)
c.lui x18, 0xffff0
li x15, -1 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x15, x16
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x20, x19, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f20, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
srlw x18, x19, x17
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ori x17, x20, -1294
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x16, 2
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
min x14, x20, x14
li x8, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x18, 3(x8)
li x12, 2415919071
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoadd.d.aqrl x17, x13, (x12)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8840782881924188839 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -159761135319911632 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f16, f19, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919072
li x16, 1 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x16, x13, (x11)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x16, x19, x18
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x17, x18, x14
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f20, x18, rdn
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1251063871 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f14, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.mv x17, x17
li x19, -1 # SDModel boundary_value: integer boundary operand
cpopw x13, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
sext.b x19, x17
li x8, 2415919020 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f14, 13(x8)
csrrs x13, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 8(x8)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f14, f20, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x20, x14
li x17, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
divw x20, x17, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f17, rdn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
mulhsu x19, x16, x17
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x17, x18, x17
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d.aq x16, x14, (x11)
c.li x20, 30
fmaxm.s f17, f17, f19
csrrs x20, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
rem x13, x16, x20
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
xori x13, x20, -1526
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x19, x20, (x8)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x14, x16, 18
c.lui x16, 0xffff2
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f18, f17, f14, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.d f13, f19, f17
csrrs x15, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
feq.s x15, f18, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
ctz x16, x19
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f19, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
srlw x15, x16, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x15, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x20, x18, 31
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x19, x13, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x19, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remuw x18, x15, x14
li x17, 397493810138967300
li x17, -1 # SDModel boundary_value: integer boundary operand
csrrw x16, dscratch1, x17
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x20
csrrs x19, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x13, 5
li x11, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x20, 10(x11)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
sext.h x19, x14
li x13, -1 # SDModel boundary_value: integer boundary operand
c.srai x13, 16
li x15, -1 # SDModel boundary_value: integer boundary operand
srl x20, x15, x18
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
min x13, x17, x13
fence.i
c.nop
fli.d f16, 0x1.0p-16
csrrs x15, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.rl x18, x13, (x8)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x20, x16, 38
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.aq x15, x15, (x10)
li x12, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x13, 4(x12)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x15, 0(x8)
li x16, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x19, x16, x18
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 16(x11)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.aq x13, x18, (x12)
fence.i
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x16, x16
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x15, x18, x13
fminm.d f15, f17, f20
csrrs x18, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
mulw x13, x15, x13
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
addw x13, x16, x19
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w.aq x16, x13, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f18, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f15, f19 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.srli x13, 52
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.slli x17, 19
li x15, -1 # SDModel boundary_value: integer boundary operand
sraiw x14, x15, 31
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f18, f13, f20, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f15, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f19, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.d x19, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x20, 0 # SDModel boundary_value: integer boundary operand
subw x20, x20, x18
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f19, x19, rtz
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x13
csrrs x20, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sltiu x13, x16, -1720
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
ctz x16, x20
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x13, x13
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
li x17, 1 # SDModel boundary_value: integer boundary operand
c.add x18, x17
li x16, 1 # SDModel boundary_value: integer boundary operand
sh3add.uw x18, x16, x20
li x15, 0 # SDModel boundary_value: integer boundary operand
bset x18, x15, x14
li x10, 2415919051
li x14, 1 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x14, x20, (x10)
fence.i
li x16, 0 # SDModel boundary_value: integer boundary operand
c.addiw x16, 3
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add x18, x20, x15
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xori x16, x19, -1373
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x16, x18
fence.i
li x16, 0 # SDModel boundary_value: integer boundary operand
clz x18, x16
fence.i
li x17, 0 # SDModel boundary_value: integer boundary operand
mulw x18, x17, x15
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x18, x20, (x11)
li x16, 1 # SDModel boundary_value: integer boundary operand
and x20, x16, x13
li x19, 0 # SDModel boundary_value: integer boundary operand
mul x14, x19, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f13, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f20, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x18, x18, x13
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f20, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f13, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
sraw x20, x14, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f18, f14, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f18, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f15, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.or x15, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f17, f17, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f14, 2(x12)
csrrs x19, fflags, x0
li x12, 2415919030 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 3(x12)
li x19, -1 # SDModel boundary_value: integer boundary operand
sltu x20, x19, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f15, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fence w, iow
fleq.s x13, f20, f15
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f19, f18, f16, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
and x20, x17, x19
fminm.d f18, f20, f16
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x19, f20, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f13, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f19, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x14, 0(x9)
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f18, 3(x10)
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
srli x13, x15, 44
li x16, 0 # SDModel boundary_value: integer boundary operand
or x15, x16, x14
c.nop
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f14, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 8(x10)
li x18, 1 # SDModel boundary_value: integer boundary operand
minu x15, x18, x19
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x14, x18, x13
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
addw x16, x13, x20
li x20, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x20, x15
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoadd.d x17, x20, (x9)
fnmsub.d f19, f18, f18, f20, dyn
csrrs x19, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x20, x18, (x9)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w.aq x16, x16, (x8)
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x19, x20, -418
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f16, f15, f17, f14, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.addiw x13, -6
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f13, rne # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addiw x15, x19, -454
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f15, f13, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f15, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x13, 0(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f13, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi x16, 1
fence.tso
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f16, f16, f19, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
xori x17, x19, 669
li x10, 2415919066
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomin.d.aqrl x16, x16, (x10)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
feq.d x13, f14, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fsgnj.s f13, f17, f17
csrrs x15, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x19, x16, x18
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x17, x18, x15
li x2, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bclri x16, x17, 54
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x14, x13
li x11, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 13(x11)
fence.i
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f13, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.xor x15, x13
fli.s f19, 2.0
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x17, f13, rmm # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x13, dyn
csrrs x15, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.andi x13, 22
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slti x20, x13, 360
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x17, 14(x8)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh3add.uw x19, x16, x14
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomaxu.d x16, x18, (x9)
fadd.d f13, f18, f18, rup
csrrs x15, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomax.d.aq x15, x17, (x9)
fli.d f17, 0x1.0p-7
csrrs x20, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slt x18, x20, x19
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x14, f18, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2415919026 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f20, 7(x8)
csrrs x16, fflags, x0
li x12, 2415919059
li x17, 1 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x17, x17, (x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
sext.h x18, x16
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoand.d x20, x15, (x12)
fence.i
c.ebreak
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
binvi x18, x13, 18
fsgnjn.d f16, f18, f18
csrrs x17, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x16, x13, (x11)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f18, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x20, x19, x19
li x9, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x15, 15(x9)
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 8(x8)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f16, x18
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f18, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
xor x14, x16, x18
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulw x14, x18, x15
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
bclri x13, x17, 38
fminm.s f19, f16, f13
csrrs x15, fflags, x0
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x17, x20, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x20, f20, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f19, f17, f16, f20, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x16, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x16, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f20, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
lui x20, 315392
li x15, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x15
csrrs x16, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add x17, x16, x19
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x17, x15
lui x13, 643072
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x20, dyn
csrrs x13, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fclass.d x17, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.w f14, x16
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f13, x15
csrrs x13, fflags, x0
li x8, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x15, 5(x8)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x17, x15, (x11)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x13, -1 # SDModel boundary_value: integer boundary operand
c.xor x14, x13
li x12, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x15, 14(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f13 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f19, f16, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
fltq.d x13, f20, f17
csrrs x17, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x19, x17, x19
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
cpopw x13, x17
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x20, x18, 14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f15, f15, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x19, x13, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x20, f14, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
c.sub x15, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f13, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f19, f14, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
bclri x17, x18, 19
fminm.s f18, f18, f20
csrrs x19, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x15, x19, (x8)
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f15, f18, f16 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f18 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.andi x15, 26
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f16, f15, f17, f15, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d.rl x15, x16, (x8)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 0(x12)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
binvi x17, x19, 22
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
add x16, x20, x15
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bclr x17, x19, x15
li x14, 1 # SDModel boundary_value: integer boundary operand
c.mv x15, x14
fltq.d x17, f19, f20
csrrs x17, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
slt x19, x14, x14
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
bclr x13, x17, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f17, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x12, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x20, 11(x12)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x14, x19, (x12)
li x13, 0 # SDModel boundary_value: integer boundary operand
c.subw x15, x13
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
addi x20, x16, 515
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f13, f18, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
fmv.w.x f14, x13
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f15, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x17, 16(sp)
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x20, x19, 12
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f17, f14, f16, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.xor x15, x15
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x15, 12(x11)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x20, x16, x20
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x20, f15, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f18, f13, f18, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x13, x19, (x11)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 0(sp)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f18, f17, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
fltq.s x18, f15, f14
csrrs x13, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4986736502923489294 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2010531366444492092 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmul.d f18, f17, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x20, f18, rdn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x19, f19, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x17, f16, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -1 # SDModel boundary_value: integer boundary operand
srl x14, x20, x14
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
clz x14, x19
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x18, 14(x8)
li x11, 2415919051
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x16, x15, (x11)
li x14, 0 # SDModel boundary_value: integer boundary operand
bexti x16, x14, 29
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f16, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f20, f15, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
ctz x14, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x16, f14 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f20, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f14, x15, rup
csrrs x14, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
and x19, x15, x14
li x9, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x15, 16(x9)
li x19, 1 # SDModel boundary_value: integer boundary operand
fcvt.d.l f17, x19, rtz
csrrs x20, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 2216513650 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f19, f17, f20 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
sllw x15, x13, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f17, f13, f20, f17, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f20, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.ebreak
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh3add.uw x20, x19, x18
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.andi x14, 10
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.w f17, x13, dyn
csrrs x18, fflags, x0
li x14, 1 # SDModel boundary_value: integer boundary operand
c.andi x14, 10
c.nop
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.srli x15, 63
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f14, f18, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f14, f18, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f13, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.mv x19, x17
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh2add x20, x16, x19
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d.rl x18, x17, (x12)
fnmadd.s f19, f19, f18, f18, rtz
csrrs x19, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f17, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bexti x17, x19, 63
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mul x20, x13, x13
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x19, x17, x17
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f16, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
sra x18, x19, x17
li x17, 1 # SDModel boundary_value: integer boundary operand
mulh x14, x17, x17
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
sll x19, x14, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x15, x14, (x10)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
zext.h x18, x15
li x19, 0 # SDModel boundary_value: integer boundary operand
minu x13, x19, x19
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add.uw x20, x20, x15
li x18, 0 # SDModel boundary_value: integer boundary operand
mulh x20, x18, x17
fence.i
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x18, 7(x8)
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x13, x16, x18
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.w f14, x16, rdn
csrrs x17, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x13, x13, 5
li x16, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f17, x16, rdn
csrrs x16, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x13, -11
li x11, 2415919017 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 15(x11)
li x17, -1 # SDModel boundary_value: integer boundary operand
srliw x18, x17, 24
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sraw x17, x15, x15
li x9, 2415919023 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x14, 10(x9)
c.li x19, 31
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.addiw x17, 21
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fclass.s x13, f19 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
subw x19, x20, x15
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x12, 2415919032 # SDModel exception_trigger: misaligned effective address for 4-byte access
sw x19, 1(x12)
li x10, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x15, 12(x10)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.subw x15, x15
li x19, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
remuw x16, x19, x13
li x16, 0 # SDModel exception_trigger: divide-by-zero operand
remw x18, x18, x16
li x18, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x18, x20
li x9, 2415919037
li x13, -1 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x13, x15, (x9)
li x18, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x18, x14
li x12, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 12(x12)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x13, dyn
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmul.d f20, f15, f17, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add x15, x16, x15
li x19, 0 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x19
csrrs x16, fflags, x0
li x10, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f20, 11(x10)
csrrs x15, fflags, x0
li x11, 2415919041
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x20, x19, (x11)
fence.tso
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fle.s x17, f13, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
slliw x18, x18, 13
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f18, 0(x12)
csrrs x17, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
c.mv x19, x19
li x18, -1 # SDModel boundary_value: integer boundary operand
bset x20, x18, x13
c.li x17, -3
li x19, 1 # SDModel boundary_value: integer boundary operand
add.uw x16, x19, x18
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.subw x14, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fadd.d f14, f13, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sltiu x20, x15, 725
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f19, 16(x11)
csrrs x14, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
addw x18, x15, x13
li x10, 2415919018 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x19, 15(x10)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulhu x16, x20, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f14, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x19, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
rem x13, x19, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f13, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.rl x19, x18, (x10)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x15, 56
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f13, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x13, x16, (x12)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f18, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divw x19, x18, x20
li x20, 1 # SDModel boundary_value: integer boundary operand
bclr x14, x20, x16
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x14, x14, x13
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x17, x14, 1997
li x12, 2415919027 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 6(x12)
csrrs x14, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f18, f14, f13, f15, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
remw x20, x15, x17
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x16, f16, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x15, x18, (x11)
li x19, 1 # SDModel boundary_value: integer boundary operand
maxu x16, x19, x14
li x18, 0 # SDModel boundary_value: integer boundary operand
maxu x16, x18, x20
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
minu x14, x18, x19
fli.d f16, 1.0
csrrs x20, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x8, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x20, 4(x8)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x17, x16, 63
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
slt x13, x16, x19
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
ctz x20, x13
fsgnjn.s f20, f20, f20
csrrs x15, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x19, x16, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add x20, x19, x19
li x8, 2415919036
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x14, x15, (x8)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x15, x17, (x11)
li x16, -1 # SDModel boundary_value: integer boundary operand
and x16, x16, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f20, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x13, -11
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fadd.d f16, f15, f19, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmsub.s f18, f13, f16, f16, dyn
csrrs x15, fflags, x0
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f16, f20, f15, f18, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x13, 4(x8)
fleq.d x20, f18, f18
csrrs x18, fflags, x0
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
slti x16, x16, -775
li x20, -1 # SDModel boundary_value: integer boundary operand
addiw x15, x20, -982
fle.s x14, f17, f17
csrrs x16, fflags, x0
fnmadd.d f18, f16, f16, f15, rmm
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f15 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, 1107341512
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
csrrw x19, dcsr, x19
fltq.d x13, f14, f20
csrrs x18, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.srai x14, 19
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.and x14, x14
c.nop
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sh3add.uw x16, x15, x14
li x19, 1 # SDModel boundary_value: integer boundary operand
cpop x19, x19
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x19, x16, (x10)
li x18, 0 # SDModel boundary_value: integer boundary operand
or x13, x18, x13
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x17, rup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f19, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x13
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x17, f18, rmm # Post data-sensitive cleanup
csrrs x14, fflags, x0
fence.i
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f13, f15, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fsub.d f14, f19, f20, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w x17, x17, (x10)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w x14, x15, (x10)
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x20, x20, (x10)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
orc.b x14, x15
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
feq.s x17, f14, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
sh2add.uw x15, x17, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f16, f18, f17, f19, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f19, f13, f16 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
addiw x18, x14, -1612
li x13, 1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f14, x13, rtz
csrrs x16, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bexti x15, x17, 12
li x15, 0 # SDModel boundary_value: integer boundary operand
max x13, x15, x13
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x17, x14, 10
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f16, x15, rdn
csrrs x14, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x18
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amominu.w.rl x19, x20, (x12)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
srli x16, x16, 13
c.lui x15, 0x1d
li x15, 0 # SDModel boundary_value: integer boundary operand
c.mv x20, x15
fmaxm.d f15, f18, f19
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f13, f15, f20 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x18, dyn
csrrs x16, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amominu.d x14, x16, (x12)
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sh3add.uw x14, x15, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f13, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f20, f15, f14, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x15, x13, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f14, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d.aq x16, x13, (x9)
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remuw x14, x19, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
srai x14, x13, 55
li x10, 2415919021 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 12(x10)
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x18, x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f13, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
li x16, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x16, x16
fleq.d x15, f13, f19
csrrs x17, fflags, x0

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