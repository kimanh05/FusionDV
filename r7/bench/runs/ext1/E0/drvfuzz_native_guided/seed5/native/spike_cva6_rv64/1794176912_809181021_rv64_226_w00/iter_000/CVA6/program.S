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
li x13, 0x1861ca08d21f9c43
li x14, 0x324398d6b1e4e10
li x15, 0xc3b7c6db4f6fe58e
li x16, 0x95821917b5ab88ac
li x17, 0xc4da3b0cd3fe6f9d
li x18, 0x25a25ff228e8ae5f
li x19, 0x14c63ac788d0e1a1
li x20, 0x25c12df3dbb767f1
li x8, 0xebde0bc4b3143734
fmv.d.x f13, x8
li x8, 0xdd8e2693efa41406
fmv.d.x f14, x8
li x8, 0xf320b2bf983f0118
fmv.d.x f15, x8
li x8, 0xf72b4e1793604865
fmv.d.x f16, x8
li x8, 0xc08f4cb179792b51
fmv.d.x f17, x8
li x8, 0x5a8171c8ceb708e9
fmv.d.x f18, x8
li x8, 0xb54ebeb4b6c8c274
fmv.d.x f19, x8
li x8, 0xc7cd2ef201125d7e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4eb2e675cbe7546b
sd x10, 0(x9)
li x10, 0x473876d35286ca41
sd x10, 8(x9)
li x10, 0xb2da0c20cf766718
sd x10, 16(x9)
li x10, 0x703de703b6cb8d8b
sd x10, 24(x9)
li x10, 0x79d5076263b72d5f
sd x10, 32(x9)
li x10, 0x979e0e4b1a13ddfe
sd x10, 40(x9)
li x10, 0xd9c06b373872d857
sd x10, 48(x9)
li x10, 0xe6529da26c347d41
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
li x15, 0 # SDModel boundary_value: integer boundary operand
c.add x16, x15
fcvt.s.d f13, f14, rup
csrrs x14, fflags, x0
li x19, 1 # SDModel boundary_value: integer boundary operand
mulhu x19, x19, x14
fcvt.l.s x17, f14, rmm
csrrs x13, fflags, x0
li x20, 1 # SDModel boundary_value: integer boundary operand
mulw x19, x20, x16
fmaxm.d f19, f15, f19
csrrs x20, fflags, x0
li x18, -1 # SDModel boundary_value: integer boundary operand
fmv.d.x f20, x18
csrrs x18, fflags, x0
srai x18, x17, 9
li x20, 1 # SDModel boundary_value: integer boundary operand
slli x18, x20, 50
li x20, -9223372036854775808
li x14, -1 # SDModel boundary_value: signed division overflow corner
divuw x13, x20, x14
fence.tso
fence.i
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f13, x8 # Pseudo instruction for data-sensitive setup
fclass.s x14, f13 # Post data-sensitive cleanup
csrrs x13, fflags, x0
fence.i
fcvt.s.wu f17, x14, dyn
csrrs x19, fflags, x0
li x8, 9221120237041090560 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fsqrt.d f18, f17, dyn # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x12, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
flw f13, 0(x12)
csrrs x17, fflags, x0
li x17, 1 # SDModel boundary_value: integer boundary operand
sllw x13, x17, x20
c.mv x13, x14
flt.s x14, f19, f16
csrrs x20, fflags, x0
li x15, 1 # SDModel boundary_value: integer boundary operand
mul x16, x15, x20
li x19, -9223372036854775808
li x18, -1 # SDModel boundary_value: signed division overflow corner
remu x17, x19, x18
c.nop
srliw x13, x19, 24
slliw x14, x17, 16
li x9, 2415919038
fld f17, 0(x9)
csrrs x15, fflags, x0
c.li x15, -23
fcvt.d.lu f13, x17, rtz
csrrs x17, fflags, x0
fence.i
fdiv.s f18, f19, f20, rne
csrrs x16, fflags, x0
mulh x20, x17, x14
remu x16, x17, x13
mul x15, x18, x13
fence.i
c.and x15, x14
fcvt.l.d x19, f13, rup
csrrs x14, fflags, x0
li x14, 9223372036854775807 # SDModel boundary_value: integer boundary operand
c.sub x15, x14
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fadd.s f19, f17, f16, rmm # Post data-sensitive cleanup
csrrs x13, fflags, x0
li x9, 2415919022 # SDModel exception_trigger: misaligned effective address for 2-byte access
sh x18, 11(x9)
slt x20, x17, x18
fltq.d x16, f13, f13
csrrs x18, fflags, x0
fdiv.d f15, f15, f15, dyn
csrrs x16, fflags, x0
li x16, -1692389221504083847
csrrw x18, mscratch, x16
fdiv.d f20, f13, f20, rtz
csrrs x13, fflags, x0
li x17, 1
csrrc x19, frm, x17
csrrw x0, frm, 4 # Pseudo instruction for data-sensitive setup
li x8, 8388607 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.w.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjn.s f16, f16, f15 # Post data-sensitive cleanup
csrrs x13, fflags, x0
c.ebreak
csrrw x0, frm, 1 # Pseudo instruction for data-sensitive setup
li x8, 4503599627370495 # Pseudo instruction for data-sensitive setup
fmv.d.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 1 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fmadd.d f14, f16, f18, f20, rne # Post data-sensitive cleanup
csrrs x16, fflags, x0
fdiv.d f15, f16, f16, dyn
csrrs x17, fflags, x0
fmv.w.x f15, x15
csrrs x14, fflags, x0
li x17, -9223372036854775808 # SDModel boundary_value: integer boundary operand
fcvt.s.w f13, x17, rmm
csrrs x17, fflags, x0
fround.s f16, f17, rdn
csrrs x19, fflags, x0
c.addi16sp sp, 16
fdiv.d f14, f13, f17, rtz
csrrs x17, fflags, x0
fminm.d f17, f16, f15
csrrs x14, fflags, x0
fmaxm.d f16, f14, f17
csrrs x16, fflags, x0
c.subw x15, x14
fence.i
li x11, 2415919026 # SDModel boundary_value: memory lower-edge effective address for 2-byte access
lhu x13, 6(x11)
xori x17, x13, -1226
li x18, -1 # SDModel boundary_value: integer boundary operand
ori x14, x18, -1401
li x8, 2139095041 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fmsub.s f15, f14, f17, f19, rup # Post data-sensitive cleanup
csrrs x14, fflags, x0
li x13, -924221905848794366
li x13, -1 # SDModel boundary_value: integer boundary operand
csrrs x19, mtval2, x13
li x16, 1 # SDModel boundary_value: integer boundary operand
mul x20, x16, x18
li x19, -2147483648 # SDModel boundary_value: integer boundary operand
fcvt.s.wu f18, x19, rmm
csrrs x20, fflags, x0
srai x14, x14, 61
li x20, -1143029411610025261
li x20, -1 # SDModel boundary_value: integer boundary operand
csrrs x19, mtval2, x20
li x14, -6148914691236517206 # SDModel boundary_value: integer boundary operand
mulw x17, x14, x15
csrrw x0, frm, 2 # Pseudo instruction for data-sensitive setup
li x8, 2147483648 # Pseudo instruction for data-sensitive setup
fmv.w.x f18, x8 # Pseudo instruction for data-sensitive setup
li x8, 0 # Pseudo instruction for data-sensitive setup
fmv.w.x f20, x8 # Pseudo instruction for data-sensitive setup
fmin.s f14, f18, f20 # Post data-sensitive cleanup
csrrs x17, fflags, x0
fence.i
li x18, 6148914691236517205 # SDModel boundary_value: integer boundary operand
srli x13, x18, 13
c.addi x14, 16
fence.i
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f18, x8 # Pseudo instruction for data-sensitive setup
fcvt.l.d x20, f18, rup # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f17, x8 # Pseudo instruction for data-sensitive setup
fmv.x.d x19, f17 # Post data-sensitive cleanup
csrrs x16, fflags, x0
li x18, -6148914691236517206 # SDModel boundary_value: integer boundary operand
slli x18, x18, 25
li x18, 0 # SDModel exception_trigger: divide-by-zero operand
div x13, x14, x18
li x8, 9218868437227405313 # Pseudo instruction for data-sensitive setup
fmv.d.x f15, x8 # Pseudo instruction for data-sensitive setup
fsgnjx.d f20, f15, f20 # Post data-sensitive cleanup
csrrs x19, fflags, x0
fcvt.lu.s x16, f16, rup
csrrs x14, fflags, x0
lui x15, 811008
fltq.s x17, f18, f13
csrrs x14, fflags, x0
lui x18, 40960
li x8, 2415919033 # SDModel exception_trigger: misaligned effective address for 4-byte access
fsw f16, 0(x8)
csrrs x19, fflags, x0
divu x16, x13, x20
c.li x13, 0
li x2, 2415919070
c.sdsp x17, 16(sp)
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f16, x8 # Pseudo instruction for data-sensitive setup
li x8, 875700998 # Pseudo instruction for data-sensitive setup
fmv.w.x f17, x8 # Pseudo instruction for data-sensitive setup
fmax.s f20, f16, f17 # Post data-sensitive cleanup
csrrs x17, fflags, x0
li x8, 2415919025 # SDModel exception_trigger: misaligned effective address for 4-byte access
c.sw x14, 8(x8)
div x17, x16, x16
li x8, 2143289344 # Pseudo instruction for data-sensitive setup
fmv.w.x f14, x8 # Pseudo instruction for data-sensitive setup
fround.s f16, f14, rne # Post data-sensitive cleanup
csrrs x15, fflags, x0
li x13, -9223372036854775779
li x13, -1 # SDModel boundary_value: integer boundary operand
csrrw x13, mcause, x13
li x19, -1 # SDModel boundary_value: integer boundary operand
c.slli x19, 23
fence.i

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
