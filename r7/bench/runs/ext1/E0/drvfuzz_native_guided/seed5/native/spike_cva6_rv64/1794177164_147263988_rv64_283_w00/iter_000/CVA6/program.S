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
li x13, 0x8d51571c49da0bb3
li x14, 0xe3c124614e4840ca
li x15, 0xa743ef1b517f0194
li x16, 0x329bd9a7a07d4c82
li x17, 0x6b17a03122ef14d0
li x18, 0xe330ade5c2b3ecd8
li x19, 0xcd3c03096fe99b04
li x20, 0xa210fe4b62a925db
li x8, 0xf64d1267a52a85d3
fmv.d.x f13, x8
li x8, 0x4760565ab60e26e4
fmv.d.x f14, x8
li x8, 0x96c744463e0ca12a
fmv.d.x f15, x8
li x8, 0xd8c88149fb0d1b4d
fmv.d.x f16, x8
li x8, 0xfd2231965a4d84b7
fmv.d.x f17, x8
li x8, 0x96c256988a88ad48
fmv.d.x f18, x8
li x8, 0x1c8c5afa0d2c41dd
fmv.d.x f19, x8
li x8, 0xdd7774b3215902a9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x9f64ea6869891830
sd x10, 0(x9)
li x10, 0xd3351a95d99069ac
sd x10, 8(x9)
li x10, 0x861f122c5306c0e1
sd x10, 16(x9)
li x10, 0xeaefa371f610b5d2
sd x10, 24(x9)
li x10, 0xa7edd658b9884e21
sd x10, 32(x9)
li x10, 0x5547cdf76f5e491
sd x10, 40(x9)
li x10, 0x1a750f6ebbdb8e38
sd x10, 48(x9)
li x10, 0x98bd8f053bdc1f96
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
fli.s f17, 0.75
csrrs x16, fflags, x0
li x16, -2147483648 # SDModel boundary_value: integer boundary operand
c.mv x17, x16
fmaxm.d f19, f19, f18
csrrs x19, fflags, x0
mulw x19, x19, x15
slti x18, x15, 416
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fcvt.d.s f18, f20 # Post data-sensitive cleanup
csrrs x15, fflags, x0
remuw x14, x13, x17
sll x18, x14, x19
li x19, 6148914691236517205 # SDModel boundary_value: integer boundary operand
slli x13, x19, 25
fcvt.w.d x18, f16, rmm
csrrs x18, fflags, x0
li x20, -9223372036854775808 # SDModel boundary_value: integer boundary operand
mulhu x18, x20, x14
froundnx.d f15, f13, dyn
csrrs x17, fflags, x0
fmaxm.s f20, f16, f15
csrrs x16, fflags, x0
fclass.s x16, f19
csrrs x20, fflags, x0
and x13, x15, x18
li x15, 6148914691236517205 # SDModel boundary_value: integer boundary operand
mulh x18, x15, x14
li x8, 2139095040 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
li x8, 4286578688 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fsub.s f19, f17, f14, rtz # Post data-sensitive cleanup
csrrs x15, fflags, x0
mulhsu x16, x16, x20
fcvt.d.wu f13, x15
csrrs x13, fflags, x0
li x20, 2147483647 # SDModel boundary_value: integer boundary operand
c.addiw x20, -19
fadd.d f20, f15, f20, rtz
csrrs x20, fflags, x0
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f18, f17, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
fsqrt.d f17, f14, rdn
csrrs x14, fflags, x0
li x14, -1 # SDModel boundary_value: integer boundary operand
c.xor x14, x14
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.d.l f16, x15, rup
csrrs x14, fflags, x0
li x14, -2193810631527082890
csrrw x18, mscratch, x14
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sll x15, x17, x14
fcvt.s.wu f16, x18, rtz
csrrs x16, fflags, x0
li x10, 2415919024 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
c.sw x13, 8(x10)
c.andi x15, 9
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
mulh x15, x17, x13
c.addw x15, x13
fnmsub.s f16, f13, f18, f15, rup
csrrs x17, fflags, x0
li x8, 2415919028 # SDModel boundary_value: memory lower-edge effective address for 1-byte access
sb x13, 4(x8)
c.or x15, x15
li x8, 2415919019 # SDModel boundary_value: memory lower-edge effective address for 4-byte access
fsw f15, 13(x8)
csrrs x14, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
xor x16, x19, x16
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f19, x8 # Pseudo instruction for data-sensitive setup
fcvtmod.w.d x15, f19, rtz # Post data-sensitive cleanup
csrrs x16, fflags, x0
fmadd.s f18, f18, f13, f14, rmm
csrrs x15, fflags, x0
fnmsub.s f17, f17, f17, f18, rup
csrrs x17, fflags, x0
fence.tso
li x19, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
remw x17, x19, x14
fcvt.l.d x20, f15, dyn
csrrs x17, fflags, x0
li x15, 0 # SDModel boundary_value: integer boundary operand
fcvt.d.w f16, x15
csrrs x13, fflags, x0
fence.i
li x14, -1 # SDModel boundary_value: integer boundary operand
mulhsu x16, x14, x16
fence.tso
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fmin.d f16, f16, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
srai x14, x13, 58
li x15, 1 # SDModel boundary_value: integer boundary operand
c.xor x14, x15
fence.i
fence.i
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 4-byte access
lw x19, 16(x12)
li x14, -1 # SDModel boundary_value: integer boundary operand
fcvt.d.w f17, x14
csrrs x20, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f15, f18, f16, f19, rdn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fcvt.w.s x13, f13, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fleq.s x15, f16, f20
csrrs x17, fflags, x0
c.addi16sp sp, 16
remw x14, x20, x14
fnmsub.s f17, f13, f13, f18, rtz
csrrs x16, fflags, x0
fence.i
li x20, 9223372036854775807 # SDModel boundary_value: integer boundary operand
add x17, x20, x13
fmaxm.d f13, f16, f19
csrrs x17, fflags, x0
li x17, 0 # SDModel exception_trigger: divide-by-zero operand
divw x15, x15, x17
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x14, f14 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fmaxm.s f16, f16, f14
csrrs x19, fflags, x0
remu x16, x17, x16
fsub.d f20, f18, f17, dyn
csrrs x20, fflags, x0
fence.i
sra x20, x20, x15
fence.i
c.xor x14, x13
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.wu.d x15, f16, rtz # Post data-sensitive cleanup
csrrs x20, fflags, x0
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
sraiw x13, x19, 18
fence.i
srai x19, x18, 41
fcvt.s.l f20, x13, dyn
csrrs x17, fflags, x0
fence.i
li x15, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.d.x f16, x15
csrrs x16, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.lu f16, x18, dyn
csrrs x16, fflags, x0
c.sub x13, x15
li x14, 0 # SDModel boundary_value: integer boundary operand
slti x17, x14, 68
li x14, -1 # SDModel boundary_value: integer boundary operand
c.andi x14, -3
li x8, 2415919072
fsw f17, 4(x8)
csrrs x15, fflags, x0
mulw x18, x13, x15
fltq.d x20, f20, f17
csrrs x13, fflags, x0
srai x19, x15, 35
li x19, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
divu x20, x19, x16
c.or x15, x13
li x18, -9223372036854775808
li x19, -1 # SDModel boundary_value: signed division overflow corner
remu x19, x18, x19
fmax.d f17, f18, f15
csrrs x14, fflags, x0
fnmadd.s f18, f17, f13, f20, dyn
csrrs x19, fflags, x0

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
