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
li x13, 0xe8dbfeb4555bcfef
li x14, 0x1df6ad52261a3755
li x15, 0x839154fa250d093c
li x16, 0x281343f626c19407
li x17, 0xf44740d477b54d0
li x18, 0x5be90ce6c8bf61b8
li x19, 0x8a59140408928459
li x20, 0x7bfebd1cc5def74f
li x8, 0x714e447a001eb5f2
fmv.d.x f13, x8
li x8, 0x12b8ec7a44a47a3b
fmv.d.x f14, x8
li x8, 0x3e8eb3b3dca525f2
fmv.d.x f15, x8
li x8, 0x965d555682b6d1d5
fmv.d.x f16, x8
li x8, 0xcc2283b7f57ce628
fmv.d.x f17, x8
li x8, 0xa77f8cc38ea5a68a
fmv.d.x f18, x8
li x8, 0xcbc8ddbe8ec7f75c
fmv.d.x f19, x8
li x8, 0xf5839efa41e5a7c4
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe3054db9d0b818db
sd x10, 0(x9)
li x10, 0xede5b533f4e93cf5
sd x10, 8(x9)
li x10, 0xb77503b5608e8d14
sd x10, 16(x9)
li x10, 0x96796110aa280774
sd x10, 24(x9)
li x10, 0xd5e573d645e4dd7c
sd x10, 32(x9)
li x10, 0x3f4431d0560a25ae
sd x10, 40(x9)
li x10, 0x2958303cae18ae05
sd x10, 48(x9)
li x10, 0x7bb5354983229b17
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh2add.uw x16, x16, x16
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
add.uw x20, x15, x19
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x14, 16(sp)
fence.i
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x14, f15, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
sltiu x16, x15, -925
li x19, 1 # SDModel boundary_value: integer boundary operand
sll x13, x19, x17
fmadd.s f16, f14, f14, f19, rmm
csrrs x13, fflags, x0
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x13, x16, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fround.s f15, f15, rup # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f20, f13, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, -4503599627370496 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f15, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f15, f18, f16, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x18, x20, (x11)
fence.i
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x18, x15, (x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f14, f16 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 2
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
csrrw x14, fflags, x20
fsub.s f19, f20, f20, rup
csrrs x15, fflags, x0
fence.i
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
subw x14, x19, x19
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x15, 16(x10)
li x13, 0 # SDModel boundary_value: integer boundary operand
and x17, x13, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f17, f19, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
feq.s x19, f16, f16
csrrs x13, fflags, x0
fmaxm.d f20, f20, f15
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f14, f17, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsub.d f13, f18, f19, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.tso
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x15, 16(x10)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x13, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
feq.s x13, f19, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoswap.d.aq x18, x13, (x11)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
bext x16, x15, x14
fence.i
fmaxm.d f15, f14, f15
csrrs x16, fflags, x0
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x20, 4(x10)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f18, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fminm.s f18, f15, f19
csrrs x16, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
bexti x15, x18, 36
fleq.s x20, f17, f16
csrrs x16, fflags, x0
fli.d f15, 0x1.0p-4
csrrs x17, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f20, 0(x9)
csrrs x19, fflags, x0
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f16, 7(x8)
csrrs x17, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
andi x18, x13, -65
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sext.b x13, x15
li x15, 1 # SDModel boundary_value: integer boundary operand
sh2add.uw x14, x15, x17
li x18, 0 # SDModel boundary_value: integer boundary operand
sh2add x20, x18, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f18, rne # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x14, 6
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.slli x13, 40
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
bexti x13, x20, 53
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.or x14, x14
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sext.b x17, x16
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x19, x16, (x8)
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x16, 9(x12)
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fmv.w.x f19, x14
csrrs x16, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mul x20, x20, x18
li x15, 1 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f13, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f18, 10(x9)
csrrs x20, fflags, x0
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x13, 4(x10)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x17, x13, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w x14, x13, (x10)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 0(sp)
li x20, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xori x18, x20, 531
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f14 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
subw x18, x18, x16
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fadd.s f15, f13, f20, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x17, f18, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x11, 2415919045
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x16, x15, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x14, f15, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
fle.d x19, f17, f17
csrrs x17, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
divw x14, x15, x15
li x20, 0 # SDModel boundary_value: integer boundary operand
sra x16, x20, x14
c.nop
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
bset x17, x18, x17
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f18, f16, f18 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhsu x16, x20, x14
li x13, 0 # SDModel boundary_value: integer boundary operand
sext.h x15, x13
c.ebreak
fmin.s f14, f15, f15
csrrs x18, fflags, x0
li x9, 2415919066
li x13, -1 # SDModel boundary_value: integer boundary operand
amomax.d.aqrl x13, x19, (x9)
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
min x20, x16, x13
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
addiw x18, x14, 2027
li x17, 1 # SDModel boundary_value: integer boundary operand
srliw x16, x17, 6
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x13, 16(sp)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f20, f18, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x13, 8(x8)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f14, f14, f13, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x14, f16, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x13, 1 # SDModel boundary_value: integer boundary operand
srli x17, x13, 9
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
addi x17, x14, -1428
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f20, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
fleq.d x14, f14, f20
csrrs x16, fflags, x0
li x12, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f14, 8(x12)
csrrs x20, fflags, x0
fsgnjn.s f20, f18, f18
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.d f16, f17, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.and x15, x15
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
addw x13, x17, x16
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
flt.s x16, f15, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.andi x14, 27
csrrwi x18, mcause, 15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f14, f16, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x15, rne
csrrs x20, fflags, x0
li x14, 7419979641665162212
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
csrrs x18, dscratch0, x14
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x14, rne
csrrs x13, fflags, x0
fence.i
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x17, x17, (x9)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f17, f17, f20, rmm # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sext.b x16, x13
fence.i
fence.tso
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmul.d f17, f19, f14, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
fminm.d f20, f20, f17
csrrs x14, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f13, f14 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fmadd.d f14, f13, f19, f19, dyn
csrrs x15, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sll x17, x18, x20
li x13, -1 # SDModel boundary_value: integer boundary operand
binv x13, x13, x14
li x15, 0 # SDModel boundary_value: integer boundary operand
c.srai x15, 30
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomax.w.aq x18, x20, (x12)
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divw x13, x19, x18
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remu x15, x20, x14
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slti x16, x19, -1404
li x11, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
flw f18, 4(x11)
csrrs x20, fflags, x0
li x16, 0 # SDModel boundary_value: integer boundary operand
clzw x13, x16
li x14, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
divw x15, x14, x17
fence.i
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 3(x12)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f16, f19 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 8(x9)
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x13, x20, (x9)
fli.d f14, min
csrrs x13, fflags, x0
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x19, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x20, f17 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fmaxm.d f15, f15, f16
csrrs x14, fflags, x0
c.lui x13, 0xfffef
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f15, f20, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x9, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x14, 12(x9)
li x18, -9223372036854775808
li x13, -1 # SDModel boundary_value: signed division overflow corner
div x18, x18, x13
li x13, 0 # SDModel boundary_value: integer boundary operand
binvi x13, x13, 11
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 0(x10)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w.aq x19, x18, (x12)
fmaxm.d f14, f16, f16
csrrs x20, fflags, x0
fleq.s x19, f20, f20
csrrs x15, fflags, x0
fsgnj.s f15, f17, f17
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x16, f17, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f19, f20, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
slli x20, x14, 45
fence.i
li x17, 1 # SDModel boundary_value: integer boundary operand
srliw x20, x17, 28
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x19, f20, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
addw x18, x17, x20
fmul.s f18, f15, f15, rne
csrrs x15, fflags, x0
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x19, 10(x9)
li x10, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f14, 5(x10)
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.d x16, f18 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
bclr x13, x18, x13
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bclri x15, x18, 0
fnmadd.d f13, f14, f20, f20, dyn
csrrs x19, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
zext.h x20, x17
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh3add x20, x13, x19
fence ir, r
fence.i
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w x15, x16, (x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 1931417304 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 3123734925 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmul.s f17, f18, f16, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f19, f19, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x17, x18, x15
li x17, -1 # SDModel boundary_value: integer boundary operand
slt x14, x17, x19
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d x16, x13, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x18, f17, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x15, rne
csrrs x14, fflags, x0
li x2, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x13, 12(sp)
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x13, x17, x18
fleq.d x14, f13, f15
csrrs x13, fflags, x0
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f14, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x19, f19, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x13, 12(x11)
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sllw x14, x15, x19
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f17, f20, f18, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 3(x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f19, f20, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x2, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x14, 8(sp)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
sub x15, x15, x14
li x10, 2415919030 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 3(x10)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
srliw x20, x15, 7
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x20, x15, (x9)
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x17, 6(x8)
li x13, 0 # SDModel boundary_value: integer boundary operand
addi x19, x13, 1629
li x10, 2415919027 # SDModel exception_trigger: misaligned effective address for 8-byte access
sd x20, 6(x10)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
binvi x19, x14, 39
li x16, 3
li x16, 1 # SDModel boundary_value: integer boundary operand
csrrw x20, frm, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 3120202209435078921 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f19, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x20, x18, 15
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x16, x15
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x18, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
divw x17, x18, x19
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f17, rne # Post data-sensitive cleanup
csrrs x19, fflags, x0
fence.i
li x12, 2415919024 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f18, 9(x12)
csrrs x14, fflags, x0
li x11, 2415919020 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.lw x13, 12(x11)
li x14, 1 # SDModel boundary_value: integer boundary operand
srl x14, x14, x15
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.slli x15, 39
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fadd.s f20, f17, f18, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
xori x19, x18, 880
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x16, f19, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, 0 # SDModel boundary_value: integer boundary operand
c.xor x13, x13
li x8, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x20, 14(x8)
li x16, 1 # SDModel boundary_value: integer boundary operand
bclr x13, x16, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x15, f17, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x16, -1 # SDModel boundary_value: integer boundary operand
cpopw x14, x16
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
add.uw x18, x14, x13
fltq.d x13, f20, f14
csrrs x13, fflags, x0
li x8, 2415919063
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x19, x15, (x8)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomax.w.rl x14, x16, (x8)
li x17, -1 # SDModel boundary_value: integer boundary operand
sllw x17, x17, x14
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli.uw x14, x16, 58
fmsub.s f20, f20, f13, f13, rup
csrrs x19, fflags, x0
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
bset x16, x16, x18
li x18, 0 # SDModel boundary_value: integer boundary operand
orc.b x16, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
sh3add x19, x13, x17
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
max x14, x15, x15
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sext.b x19, x17
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
andi x17, x16, 236
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x13, f17, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f19, f15, f13, f19, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoswap.w.aq x13, x15, (x10)
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f20, f18, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f13, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmaxm.s f19, f18, f14
csrrs x15, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
ori x15, x13, 923
fnmsub.s f16, f19, f19, f15, dyn
csrrs x13, fflags, x0
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w.aq x18, x16, (x11)
li x19, -1 # SDModel boundary_value: integer boundary operand
bclri x17, x19, 10
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
sh2add.uw x20, x18, x13
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 16(x12)
csrrs x14, fflags, x0
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
bseti x13, x18, 28
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x20, x20, (x8)
li x20, 0 # SDModel boundary_value: integer boundary operand
mulh x16, x20, x20
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.srli x14, 27
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
div x14, x17, x15
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f14, f17 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, -1 # SDModel boundary_value: integer boundary operand
binv x18, x13, x14
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.s.d f19, f15, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
sra x17, x15, x18
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f14, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x18, 16(x10)
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x18, dyn
csrrs x17, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoxor.d.rl x15, x14, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x17, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f13, f15, f13 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x12, 2415919034
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x18, x13, (x12)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slt x13, x16, x15
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
orc.b x20, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fsub.d f20, f13, f17, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fle.s x20, f20, f19 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fle.d x19, f14, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f18, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xori x19, x19, 93
li x14, 0 # SDModel exception_trigger: divide-by-zero operand
remu x14, x20, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f19, rup # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
srai x16, x19, 28
li x13, 1 # SDModel boundary_value: integer boundary operand
xori x15, x13, -1357
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x16, rdn
csrrs x19, fflags, x0
fmaxm.s f19, f18, f15
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f16, f16, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x11, 2415919043
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
amoor.d.aqrl x20, x15, (x11)
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f20, f17, f13, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f16, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
flt.d x17, f17, f19 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x12, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x17, 16(x12)
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x18, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x17, f17, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x14, rmm
csrrs x16, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x17, x14, x15
li x17, -9223372036854775808
li x15, -1 # SDModel boundary_value: signed division overflow corner
remuw x20, x17, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f20, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
add x16, x14, x15
li x15, 0 # SDModel boundary_value: integer boundary operand
min x16, x15, x13
li x16, 1 # SDModel boundary_value: integer boundary operand
ctz x14, x16
fence.i
c.ebreak
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f19, x15
csrrs x17, fflags, x0
fence.i
li x11, 2415919069
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoadd.w.aqrl x15, x19, (x11)
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
clzw x20, x17
li x17, 0 # SDModel boundary_value: integer boundary operand
sub x20, x17, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x13, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x15, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slti x16, x15, 1396
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmax.s f13, f19, f18 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
c.srai x14, 17
li x18, 1 # SDModel boundary_value: integer boundary operand
clzw x14, x18
c.nop
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
fence.i
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
subw x18, x14, x13
li x11, 2415919059
li x13, 1 # SDModel boundary_value: integer boundary operand
amomax.w.aqrl x13, x17, (x11)
li x16, -1 # SDModel boundary_value: integer boundary operand
binv x18, x16, x16
li x11, 2415919027 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x20, 5(x11)
fsub.d f17, f17, f17, dyn
csrrs x17, fflags, x0
li x9, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
sw x15, 10(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f14, f18, f15 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x18, 0 # SDModel boundary_value: integer boundary operand
c.addiw x18, 17
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.s.w f20, x14, dyn
csrrs x19, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f13, 0(x10)
csrrs x17, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fld f13, 0(x8)
csrrs x15, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
and x19, x13, x19
li x20, 0 # SDModel boundary_value: integer boundary operand
orc.b x14, x20
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d.aq x18, x19, (x11)
li x11, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x15, x17, (x11)
li x10, 2415919064
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
amoxor.w.aqrl x16, x16, (x10)
li x15, 0 # SDModel boundary_value: integer boundary operand
c.sub x13, x15
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraw x20, x13, x14
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsub.d f17, f17, f15, dyn # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.d x15, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.swsp x15, 0(sp)
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f18, f15, f20, f18, rup # Post data-sensitive cleanup
csrrs x19, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f18, f14, f20, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnj.d f19, f15, f19 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x10, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x10)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x15, x15, 7
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.andi x14, -22
fltq.d x17, f16, f18
csrrs x17, fflags, x0
li x18, 2147483647 # SDModel boundary_value: integer boundary operand
slt x16, x18, x14
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.d x14, f13, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x20, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
div x15, x19, x20
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405311 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f20, f20, f19, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
feq.s x14, f16, f18 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x20, x15, 26
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x17, x16, x14
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x19, 0(sp)
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x15, 8(sp)
fence io, iorw
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 2077842170248970721 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, -7346507746476265013 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f19, f18, f20, rmm # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f20, 8(x12)
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x14, f15, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 9218868437227405312 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fadd.d f13, f19, f16, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2415919044
li x20, 1 # SDModel boundary_value: integer boundary operand
amoand.d.aqrl x20, x20, (x8)
li x2, 2415919021 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x14, 12(sp)
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amomin.d x19, x17, (x12)
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.l f19, x17, rmm
csrrs x15, fflags, x0
li x16, 1 # SDModel boundary_value: integer boundary operand
orc.b x16, x16
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
clz x17, x15
fmaxm.d f13, f14, f15
csrrs x19, fflags, x0
li x14, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x14, x19
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x15, -5
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomax.d x17, x16, (x10)
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh2add x18, x18, x19
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x14, x13
fence o, iw
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
xor x20, x19, x15
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x17, x19, x20
li x17, 0 # SDModel boundary_value: integer boundary operand
sh1add x13, x17, x18
li x8, 2415919022 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 10(x8)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fround.s f13, f18, rdn # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lwu x16, 14(x10)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.l f17, x15, rdn
csrrs x18, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w.aq x18, x20, (x10)
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slliw x17, x18, 2
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w x16, x14, (x12)
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x14, x19
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f15, f14, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence o, orw
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f16, f20, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f13, x19
csrrs x18, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
c.sub x15, x15
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f13, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f20, f14, f13, f17, rne # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f13, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x17, f13, rtz # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x19, f14, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srli x14, 34
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
mulh x19, x13, x18
li x9, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f18, 16(x9)
csrrs x14, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.add x16, x20
li x19, 0 # SDModel boundary_value: integer boundary operand
xori x15, x19, -242
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f19, f18, f19, rne # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f18, f19, f16 # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoor.w x19, x19, (x10)
li x16, 0 # SDModel boundary_value: integer boundary operand
sh1add x16, x16, x19
li x13, 1 # SDModel boundary_value: integer boundary operand
c.srai x13, 2
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amomaxu.d x17, x14, (x11)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f13, f14, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
cpop x14, x20
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
addi x18, x16, 398
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f13, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amominu.d.rl x17, x15, (x11)
li x8, 2415919052
li x16, -9223372036854775808 # SDModel boundary_value: integer boundary operand
amoxor.d.aqrl x16, x14, (x8)
li x9, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x16, 5(x9)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x19, f18, rmm # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.sub x13, x14
li x15, 0 # SDModel boundary_value: integer boundary operand
c.subw x13, x15
li x10, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fsd f16, 3(x10)
csrrs x19, fflags, x0
li x11, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x15, 16(x11)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
bseti x20, x14, 9
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f14, f19, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f15, x15, rdn
csrrs x18, fflags, x0
li x9, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x14, 0(x9)
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fmin.d f19, f13, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x13, 2147483647 # SDModel boundary_value: integer boundary operand
cpop x19, x13
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mul x14, x17, x13
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lb x16, 11(x10)
li x16, 9223372036854775807 # SDModel boundary_value: integer boundary operand
minu x19, x16, x15
li x14, 0 # SDModel boundary_value: integer boundary operand
slti x15, x14, -131
li x19, 0 # SDModel boundary_value: integer boundary operand
and x14, x19, x17
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoor.d.aq x14, x13, (x8)
li x13, 1 # SDModel boundary_value: integer boundary operand
sh1add.uw x18, x13, x13
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fle.s x13, f18, f16 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomin.w x15, x13, (x10)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bext x20, x19, x13
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x19, x19, x19
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amomaxu.w x16, x15, (x8)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x16, f16, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f16, f19, f14, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srliw x16, x14, 3
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.or x14, x13
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
remw x19, x15, x17
fence.tso
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x13, f18, rmm # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ld x13, 16(x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
flt.s x17, f13, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fnmsub.d f14, f20, f16, f16, rtz
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 733566601195210702 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f16, f19, f13 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
sh1add.uw x16, x17, x18
li x19, 0 # SDModel boundary_value: integer boundary operand
srai x19, x19, 14
li x12, 2415919032
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amoswap.d.aqrl x17, x16, (x12)
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sll x16, x19, x13
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x15, rtz
csrrs x13, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f13, f14, f17, f19, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919016 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.sdsp x15, 16(sp)
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ldsp x15, 0(sp)
li x13, -1 # SDModel boundary_value: integer boundary operand
c.addw x13, x13
li x13, 1 # SDModel boundary_value: integer boundary operand
sra x16, x13, x18
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
sh x20, 0(x12)
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slt x18, x16, x15
li x14, 1 # SDModel boundary_value: integer boundary operand
bclri x13, x14, 31
fnmsub.s f13, f15, f15, f20, rne
csrrs x20, fflags, x0
fence.tso
fdiv.d f15, f14, f14, rtz
csrrs x20, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x16, f15, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f17, f20, f19, f17, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.d f15, f14, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f17, f20, f16 # Post data-sensitive cleanup
csrrs x14, fflags, x0
fle.s x13, f18, f18
csrrs x14, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x16, 8(sp)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x18, f13, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, -1 # SDModel boundary_value: integer boundary operand
addw x20, x17, x17
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x14
csrrs x18, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
c.xor x13, x14
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x14, x14, x20
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x19, x15, (x8)
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.slli x16, 47
li x12, 2415919025 # SDModel exception_trigger: misaligned effective address for 2-byte access
lh x17, 8(x12)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x19, f15, rtz # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
srai x13, x18, 33
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sh1add.uw x17, x20, x15
li x10, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoor.w.rl x18, x18, (x10)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fclass.s x16, f18 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x19, -1 # SDModel boundary_value: integer boundary operand
slti x20, x19, 1862
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x15, x15
fence.i
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divuw x16, x19, x18
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f19, x20, dyn
csrrs x13, fflags, x0
li x8, 2415919028 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x19, 5(x8)
li x17, 0 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f15, x17, rdn
csrrs x16, fflags, x0
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
andi x15, x14, -1156
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
fsd f13, 0(x10)
csrrs x20, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f13, f17 # Post data-sensitive cleanup
csrrs x18, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f19, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
sraiw x19, x18, 2
li x8, 2415919045
li x16, -6148914691236517206 # SDModel boundary_value: integer boundary operand
amomaxu.w.aqrl x16, x16, (x8)
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f15, x15
csrrs x14, fflags, x0
li x17, -6148914691236517206 # SDModel boundary_value: integer boundary operand
max x15, x17, x16
csrrci x14, dscratch1, 17
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsub.s f17, f20, f16, dyn # Post data-sensitive cleanup
csrrs x14, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f15, f15, f13 # Post data-sensitive cleanup
csrrs x17, fflags, x0
lui x13, 671744
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
srlw x13, x17, x14
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
min x20, x18, x18
c.nop
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
cpopw x14, x20
fence.i
li x20, 0 # SDModel exception_trigger: divide-by-zero operand
divuw x19, x14, x20
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x17, f13, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f16, rtz # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoadd.w x15, x13, (x12)
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f14, f20, f17, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.d f18, f13, f19, rne # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
sd x19, 7(x12)
fence io, ior
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x17, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
li x17, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divw x17, x17, x16
li x18, 1 # SDModel boundary_value: integer boundary operand
sraw x13, x18, x15
c.nop
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
fmv.w.x f13, x16
csrrs x16, fflags, x0
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
flt.s x18, f20, f17 # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoxor.w x19, x15, (x8)
c.li x13, 24
fleq.s x15, f17, f15
csrrs x13, fflags, x0
lui x13, 753664
li x14, -1 # SDModel boundary_value: integer boundary operand
ori x17, x14, 1485
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
maxu x14, x15, x15
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x15, 4(x8)
li x12, 2415919029 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f18, 3(x12)
csrrs x13, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4210715569 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fmin.s f15, f20, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
ctzw x20, x14
fdiv.d f19, f18, f18, rne
csrrs x15, fflags, x0
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 16(x12)
fli.s f17, 32768.0
csrrs x18, fflags, x0
fli.d f20, 0.5
csrrs x17, fflags, x0
li x8, 2415919025 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
lw x16, 7(x8)
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amomin.w.rl x16, x19, (x8)
fleq.s x15, f13, f17
csrrs x19, fflags, x0
li x12, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x18, 4(x12)
li x17, 0 # SDModel boundary_value: integer boundary operand
fmv.d.x f17, x17
csrrs x20, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
max x15, x18, x14
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
or x19, x15, x16
li x13, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
div x16, x13, x18
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmax.d f19, f15, f14 # Post data-sensitive cleanup
csrrs x19, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.s x13, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
and x19, x13, x16
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f14, f13, f19, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
c.nop
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
min x14, x19, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmsub.d f14, f14, f17, f13, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x17, 9
li x14, 2147483647 # SDModel boundary_value: integer boundary operand
bext x15, x14, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f20, f13, f16, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
slli.uw x19, x20, 36
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
sltiu x19, x19, 106
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
bclr x15, x14, x16
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
c.addiw x15, -6
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
ctz x17, x14
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f17, f16, f15, f13, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
sltu x20, x16, x17
fdiv.d f20, f13, f13, dyn
csrrs x19, fflags, x0
li x15, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
sub x20, x19, x16
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sra x14, x13, x19
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sraw x14, x20, x20
li x20, 0 # SDModel boundary_value: integer boundary operand
sra x16, x20, x20
fle.d x15, f13, f13
csrrs x19, fflags, x0
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
clz x19, x17
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sltu x13, x13, x18
li x11, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x15, 8(x11)
li x20, 15
li x20, 1 # SDModel boundary_value: integer boundary operand
csrrs x18, fflags, x20
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
rem x19, x17, x19
li x14, 1 # SDModel boundary_value: integer boundary operand
sh2add x18, x14, x19
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
flt.d x20, f20, f15 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, 0 # SDModel exception_trigger: divide-by-zero operand
remuw x13, x14, x19
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fround.s f20, f19, rdn # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f14, f16, f19 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x14, x13
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x16, 11(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.d x14, f14, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addi x17, x20, 1393
fmaxm.d f14, f17, f14
csrrs x19, fflags, x0
li x13, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x17, x13, x17
li x16, 2147483647 # SDModel boundary_value: integer boundary operand
xor x16, x16, x17
li x9, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f17, 7(x9)
csrrs x20, fflags, x0
fminm.s f20, f16, f13
csrrs x19, fflags, x0
li x14, 0 # SDModel boundary_value: integer boundary operand
bclr x17, x14, x20
li x19, -1 # SDModel boundary_value: integer boundary operand
or x19, x19, x14
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
cpop x18, x20
fmul.s f13, f17, f17, rdn
csrrs x14, fflags, x0
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli.uw x15, x13, 35
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 5955407842029361853 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmax.d f17, f18, f13 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, -1 # SDModel boundary_value: integer boundary operand
clz x15, x15
li x9, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x18, 8(x9)
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f16, f17, dyn # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
mulhu x13, x14, x15
li x20, 1 # SDModel boundary_value: integer boundary operand
slliw x18, x20, 8
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fclass.s x17, f20 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.wu f18, x19
csrrs x13, fflags, x0
li x8, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoswap.d.rl x18, x16, (x8)
li x16, 1 # SDModel boundary_value: integer boundary operand
mul x19, x16, x18
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -429959780757959343 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 4469838509483667481 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fmul.d f16, f20, f13, rtz # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x15, 0 # SDModel exception_trigger: divide-by-zero operand
remu x20, x20, x15
csrrw x0, frm, 3 # Pseudo instruction for data-sensitive setup
li x8, 2139095039 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 8388608 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f18, f18, f17, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x9, 2415919024 # SDModel exception_trigger: misaligned effective address for 2-byte access
lhu x17, 9(x9)
li x14, -9223372036854775808
li x20, -1 # SDModel boundary_value: signed division overflow corner
divuw x19, x14, x20
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f18, f20, f15 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remu x14, x19, x16
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
min x19, x15, x14
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
ctz x16, x20
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 1882438759 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 3665634682 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fdiv.s f13, f14, f17, rup # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x10, 2415919018 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
ld x16, 14(x10)
li x10, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
amoxor.d x15, x19, (x10)
li x14, 1 # SDModel boundary_value: integer boundary operand
c.subw x15, x14
li x17, 1 # SDModel boundary_value: integer boundary operand
mulhu x17, x17, x18
fence.i
li x9, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x14, 4(x9)
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoand.w.aq x15, x20, (x8)
li x18, 0 # SDModel boundary_value: integer boundary operand
orc.b x20, x18
c.lui x16, 0xfffee
li x20, 1 # SDModel boundary_value: integer boundary operand
bset x20, x20, x18
fence.i
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.subw x14, x15
li x17, 0 # SDModel boundary_value: integer boundary operand
slli.uw x15, x17, 16
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
cpopw x18, x20
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
srai x18, x14, 25
li x20, 0 # SDModel boundary_value: integer boundary operand
c.add x17, x20
csrrci x13, frm, 26
li x18, 9223372036854775807 # SDModel boundary_value: integer boundary operand
xor x19, x18, x18
li x2, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lwsp x15, 0(sp)
li x17, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x17, x17, x14
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
srlw x20, x16, x18
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f20, rtz # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.tso
li x10, 2415919021 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
lbu x18, 11(x10)
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mul x19, x14, x19
li x9, 2415919031 # SDModel exception_trigger: misaligned effective address for 8-byte access
ld x14, 2(x9)
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
ctz x18, x14
c.lui x13, 0xfffe8
li x13, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhsu x13, x13, x15
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amominu.w.aq x15, x13, (x12)
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmax.s f17, f18, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x8, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x14, 16(x8)
fence.i
li x14, -2147483648 # SDModel boundary_value: integer boundary operand
zext.h x13, x14
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x20, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.and x13, x15
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
amoadd.w.aq x17, x19, (x8)
li x11, 2415919048
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
amoand.w.aqrl x18, x18, (x11)
li x17, 1 # SDModel boundary_value: integer boundary operand
clz x20, x17
li x19, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f15, x19, rup
csrrs x14, fflags, x0
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f13, x15, dyn
csrrs x13, fflags, x0
li x17, 2147483647 # SDModel boundary_value: integer boundary operand
binvi x13, x17, 18
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fcvt.lu.s x18, f15, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x2, 2415919025 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sdsp x17, 8(sp)
li x11, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
amoswap.w.rl x16, x17, (x11)
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x15, x13, x15
fence.i
li x12, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
amoadd.d.aq x15, x13, (x12)
li x15, 9223372036854775807 # SDModel boundary_value: integer boundary operand
slliw x14, x15, 16
li x13, 9223372036854775807 # SDModel boundary_value: integer boundary operand
sh1add x15, x13, x19
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
c.ldsp x15, 0(sp)
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
add.uw x19, x14, x15
li x14, 1 # SDModel boundary_value: integer boundary operand
ctz x15, x14
li x10, 2415919029 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.lw x14, 4(x10)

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