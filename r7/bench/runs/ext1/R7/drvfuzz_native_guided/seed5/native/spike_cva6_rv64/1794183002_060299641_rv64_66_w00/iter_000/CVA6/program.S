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
li x13, 0x990500507138839c
li x14, 0xd2824b1a26d1b667
li x15, 0x3b15546fa74242d5
li x16, 0xee5ea5e4eeeb3c43
li x17, 0xa4f01651b6d8c359
li x18, 0xa2e14a55cc9d2cb4
li x19, 0xa69657077c553bfc
li x20, 0xc4d6234352120074
li x8, 0x852b66b713fb373f
fmv.d.x f13, x8
li x8, 0x1082e39e812ad545
fmv.d.x f14, x8
li x8, 0xee2b34d62f98f6de
fmv.d.x f15, x8
li x8, 0xdd17168f193063cd
fmv.d.x f16, x8
li x8, 0xbb4649ebc09c8fa1
fmv.d.x f17, x8
li x8, 0xae54bdf7175e2e2c
fmv.d.x f18, x8
li x8, 0xad74e269a0e7955f
fmv.d.x f19, x8
li x8, 0xd9942ebe94a87f0f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xeda4f43f41f1e357
sd x10, 0(x9)
li x10, 0x345b92de3d5cde89
sd x10, 8(x9)
li x10, 0x82a5a4801770b43e
sd x10, 16(x9)
li x10, 0xe0143d8e60ec282a
sd x10, 24(x9)
li x10, 0xc77994823105800d
sd x10, 32(x9)
li x10, 0x91287983799d6a68
sd x10, 40(x9)
li x10, 0x69200494e227d071
sd x10, 48(x9)
li x10, 0x659fecaa3d1ff81c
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
lui x20, 454656
divw x17, x18, x13
fmadd.s f16, f14, f14, f19, rmm
csrrs x16, fflags, x0
li x2, -2147483648 # SDModel boundary_value: integer boundary operand
c.addi16sp sp, 16
fcvt.d.lu f16, x14, rup
csrrs x17, fflags, x0
li x13, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.or x14, x13
fence.i
fcvt.s.lu f15, x18, rne
csrrs x17, fflags, x0
li x8, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 8-byte access
fld f18, 6(x8)
csrrs x20, fflags, x0
c.addi16sp sp, 16
li x12, 2415919036
lhu x18, 10(x12)
csrrsi x18, cycle, 22
fcvtmod.w.d x18, f18, rtz
csrrs x16, fflags, x0
li x12, 2415919057
ld x20, 9(x12)
li x8, 2415919033
sd x19, 8(x8)
fnmsub.s f17, f17, f13, f13, rmm
csrrs x18, fflags, x0
fence.i
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x15, 19
li x12, 2415919034
sd x17, 3(x12)
li x19, 9223372036854775807 # SDModel boundary_value: integer boundary operand
mulhu x15, x19, x20
li x15, 0 # SDModel boundary_value: integer boundary operand
mulw x14, x15, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.s x16, f16, dyn # Post data-sensitive cleanup
csrrs x18, fflags, x0
sll x19, x16, x15
fcvt.w.d x17, f16, rtz
csrrs x20, fflags, x0
sllw x16, x17, x16
li x19, -6148914691236517206 # SDModel boundary_value: integer boundary operand
fcvt.d.l f15, x19, dyn
csrrs x13, fflags, x0
li x16, 6148914691236517205 # SDModel boundary_value: integer boundary operand
addw x18, x16, x15
fcvt.lu.d x16, f13, dyn
csrrs x15, fflags, x0
fmaxm.d f15, f16, f16
csrrs x16, fflags, x0
fminm.d f18, f17, f18
csrrs x18, fflags, x0
fltq.s x14, f16, f16
csrrs x19, fflags, x0
mulh x18, x13, x15
divw x14, x19, x16
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, -9223372036854775808 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.d.x f20, x8 # Pseudo instruction for data-sensitive setup
fnmsub.d f18, f14, f20, f14, rdn # Post data-sensitive cleanup
csrrs x18, fflags, x0
fence.i
c.or x13, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fnmsub.s f20, f17, f14, f15, rdn # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fcvt.d.s f15, f19
csrrs x17, fflags, x0
fmsub.s f14, f18, f15, f13, dyn
csrrs x16, fflags, x0
fence.i
mulhu x14, x20, x15
fence.i
fnmsub.d f13, f18, f16, f17, rdn
csrrs x18, fflags, x0
fmaxm.s f15, f17, f15
csrrs x20, fflags, x0
feq.d x17, f17, f18
csrrs x20, fflags, x0
li x13, -9223372036854775808
li x16, -1 # SDModel boundary_value: signed division overflow corner
remuw x19, x13, x16
mulhsu x15, x17, x20
li x17, -6013539855784491232
li x17, -2147483648 # SDModel boundary_value: integer boundary operand
csrrw x19, mtval, x17
li x15, 2147483647 # SDModel boundary_value: integer boundary operand
c.srli x15, 24
fmsub.d f17, f13, f17, f20, rne
csrrs x18, fflags, x0
fminm.d f16, f16, f20
csrrs x17, fflags, x0
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fnmadd.s f13, f13, f14, f13, rup # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x14, -9130473493642459052
csrrs x20, dpc, x14
fcvt.lu.d x19, f17, rmm
csrrs x16, fflags, x0
c.lui x14, 0xffff3
fmadd.s f19, f13, f15, f15, rtz
csrrs x13, fflags, x0
li x12, 2415919026 # SDModel exception_trigger: misaligned effective address for 4-byte access
lwu x17, 7(x12)
slt x19, x20, x17
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
flt.s x15, f15, f18 # Post data-sensitive cleanup
csrrs x20, fflags, x0
divuw x19, x17, x19
li x14, 6148914691236517205 # SDModel boundary_value: integer boundary operand
c.addw x15, x14
fmadd.d f13, f16, f18, f18, dyn
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.d f14, f14, rup # Post data-sensitive cleanup
csrrs x16, fflags, x0
fence.i
fmax.s f19, f15, f15
csrrs x17, fflags, x0
fence.i
li x14, -9223372036854775808 # SDModel boundary_value: integer boundary operand
c.srai x14, 51
fmul.d f20, f17, f19, dyn
csrrs x16, fflags, x0
c.ebreak
slti x20, x19, 1143
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
froundnx.s f15, f14, dyn # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
divu x14, x16, x18
li x19, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x14, x19, x17
addiw x16, x17, -1564
li x15, -9223372036854775808
li x17, -1 # SDModel boundary_value: signed division overflow corner
rem x20, x15, x17
c.addi x17, 2
li x12, 2415919017 # SDModel exception_trigger: misaligned effective address for 8-byte access
c.sd x13, 16(x12)
fcvt.lu.s x20, f20, rdn
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.add x14, x13
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
fsqrt.s f17, f18, dyn # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -9223372036854775808 # SDModel boundary_value: integer boundary operand
sllw x18, x18, x15
fle.s x20, f13, f14
csrrs x14, fflags, x0
li x8, 2415919050
fsw f16, 3(x8)
csrrs x19, fflags, x0
li x19, 0 # SDModel boundary_value: integer boundary operand
srlw x17, x19, x14
li x14, 0 # SDModel boundary_value: integer boundary operand
c.or x13, x14
fence.i
fleq.d x19, f13, f14
csrrs x16, fflags, x0
fence.i
li x18, -2147483648 # SDModel boundary_value: integer boundary operand
fmv.w.x f17, x18
csrrs x13, fflags, x0
fdiv.s f18, f19, f20, rup
csrrs x15, fflags, x0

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
