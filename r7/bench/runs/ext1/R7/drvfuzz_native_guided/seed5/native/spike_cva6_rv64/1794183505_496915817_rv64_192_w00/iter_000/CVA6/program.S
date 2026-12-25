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
li x13, 0x7bd7c9c4abab2df3
li x14, 0x13997a33ff02a5f6
li x15, 0x390c07027dc48c0
li x16, 0x14add161417af76f
li x17, 0x8aea37097bb2c3cb
li x18, 0x591fabd4899c16c6
li x19, 0xd50c7b5a2960db46
li x20, 0x56097c1bd6e05182
li x8, 0x3dbe0b5dc1b772c2
fmv.d.x f13, x8
li x8, 0x68c2aebf7acab792
fmv.d.x f14, x8
li x8, 0x89f4b4f6ff639ca9
fmv.d.x f15, x8
li x8, 0x54c26cf290c92b12
fmv.d.x f16, x8
li x8, 0x38e7c87c3b4d0a31
fmv.d.x f17, x8
li x8, 0xe2aea9f06c043497
fmv.d.x f18, x8
li x8, 0x278452d1ef201c35
fmv.d.x f19, x8
li x8, 0xe22831891aa37c9d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd06cc66bd7868d2
sd x10, 0(x9)
li x10, 0xde70ff2d26fdafc5
sd x10, 8(x9)
li x10, 0x6fab194dc31e9bb4
sd x10, 16(x9)
li x10, 0xd9ff61305f1551ac
sd x10, 24(x9)
li x10, 0xbcc92c9eee54f61
sd x10, 32(x9)
li x10, 0xa70fbc97b39d1d8b
sd x10, 40(x9)
li x10, 0x9e3e5bec373475a
sd x10, 48(x9)
li x10, 0xc2a457a5df80b6dd
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fmv.x.w x17, f17
csrrs x14, fflags, x0
mulhu x18, x19, x15
li x13, 1 # SDModel boundary_value: integer boundary operand
mulhu x16, x13, x14
mulh x13, x20, x19
remw x13, x15, x18
li x18, 3
csrrw x16, frm, x18
mulhu x20, x16, x13
fmin.s f20, f19, f15
csrrs x16, fflags, x0
fcvt.s.wu f15, x13, dyn
csrrs x13, fflags, x0
mulh x18, x16, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
fence ior, o
feq.d x14, f14, f14
csrrs x19, fflags, x0
fmv.d.x f14, x13
csrrs x17, fflags, x0
fcvt.w.s x18, f15, dyn
csrrs x20, fflags, x0
fltq.s x17, f17, f20
csrrs x17, fflags, x0
fcvt.wu.s x16, f16, rmm
csrrs x13, fflags, x0
xor x14, x14, x18
fmsub.s f13, f14, f20, f19, dyn
csrrs x17, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f20, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x2, 2415919072
c.sdsp x13, 0(sp)
fence.i
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f19, f16, f20, f16, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fmaxm.d f17, f16, f20
csrrs x19, fflags, x0
fence.i
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
xori x19, x20, -1294
li x19, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulw x18, x19, x16
li x14, -1 # SDModel boundary_value: integer boundary operand
mulhsu x15, x14, x16
flt.d x19, f13, f15
csrrs x19, fflags, x0
fcvt.w.d x13, f13, rdn
csrrs x16, fflags, x0
li x9, 2415919033 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.ld x14, 0(x9)
li x12, 2415919053
c.sd x15, 16(x12)
li x20, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x17, x20, 59
fminm.d f20, f15, f20
csrrs x14, fflags, x0
fmin.s f19, f18, f13
csrrs x19, fflags, x0
or x15, x18, x18
remuw x15, x20, x16
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x20, f20, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
sraw x20, x19, x13
li x17, -1 # SDModel boundary_value: integer boundary operand
addw x15, x17, x19
li x11, 2415919061
flw f20, 10(x11)
csrrs x18, fflags, x0
srai x13, x20, 13
fcvt.wu.d x19, f17, rmm
csrrs x20, fflags, x0
li x18, 1 # SDModel boundary_value: integer boundary operand
fmv.d.x f14, x18
csrrs x16, fflags, x0
c.xor x13, x15
c.lui x17, 0x18
fminm.s f17, f15, f14
csrrs x14, fflags, x0
mul x19, x17, x17
li x16, -1668951870341814081
csrrw x18, mscratch, x16
remuw x15, x20, x14
fence.i
li x15, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x13, x15, x14
srl x15, x18, x19
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulhu x17, x14, x14
fence.i
li x2, 2415919032 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.swsp x17, 0(sp)
div x20, x20, x17
fcvt.lu.s x14, f15, dyn
csrrs x13, fflags, x0
li x17, 1
li x17, 9223372036854775807 # SDModel boundary_value: integer boundary operand
csrrw x14, frm, x17
c.lui x18, 0x10
mulh x14, x18, x17
fcvt.d.s f16, f13
csrrs x16, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
c.addw x13, x15
li x8, 2415919064
sd x19, 3(x8)
sub x16, x15, x15
fence.i
divw x20, x19, x13
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x18, f20 # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
fcvt.s.lu f13, x20, dyn
csrrs x14, fflags, x0
fsqrt.d f19, f14, dyn
csrrs x17, fflags, x0
fence.i
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmax.s f15, f16, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x16, 431234755668905258
csrrw x14, dscratch0, x16
fcvt.l.s x18, f20, dyn
csrrs x19, fflags, x0
c.lui x18, 0xb
li x20, -2147483648 # SDModel boundary_value: integer boundary operand
addi x15, x20, -2025
fminm.d f20, f15, f14
csrrs x19, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fmadd.s f20, f16, f20, f14, dyn # Post data-sensitive cleanup
csrrs x19, fflags, x0
fsgnjn.d f15, f18, f16
csrrs x14, fflags, x0
fence.tso
fence.i
fmax.d f19, f19, f20
csrrs x18, fflags, x0
li x10, 2415919065
lbu x20, 12(x10)
fence.i
c.srli x13, 54
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.andi x14, -22
fmaxm.s f15, f16, f17
csrrs x15, fflags, x0
csrrw x0, frm, 0 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f19, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.s f20, f18, f19 # Post data-sensitive cleanup
csrrs x20, fflags, x0
c.lui x18, 0xffff2
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f14, f16, f17 # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsub.s f16, f18, f17, rdn
csrrs x16, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.d f16, f16, f15, f14, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.w x14, f14 # Post data-sensitive cleanup
csrrs x13, fflags, x0
xori x14, x14, -1645
li x18, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
divw x16, x18, x18
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fsgnj.s f16, f20, f18 # Post data-sensitive cleanup
csrrs x17, fflags, x0
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f13, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f20, f19, f13, f14, dyn # Post data-sensitive cleanup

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
