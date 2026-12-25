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
li x13, 0x40f97bdc97a7085e
li x14, 0x722eafa30b6831bd
li x15, 0xdf38b5d95957b814
li x16, 0x4f8955766c893d2d
li x17, 0xbc55e80f4e114f19
li x18, 0xb04d6e2e2fe81a18
li x19, 0xa0310d536c388e78
li x20, 0xca0cf1b1ceb6256f
li x8, 0x3228c0ef83a18b6d
fmv.d.x f13, x8
li x8, 0xd4ffc5524ff88659
fmv.d.x f14, x8
li x8, 0xdcf2210e451b45da
fmv.d.x f15, x8
li x8, 0x4146c0ad78eed30e
fmv.d.x f16, x8
li x8, 0x224d60ece5507669
fmv.d.x f17, x8
li x8, 0x95ba2af0ffd1d74e
fmv.d.x f18, x8
li x8, 0x7478ddea1ec4dfd2
fmv.d.x f19, x8
li x8, 0xec49207c1a85b410
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6585ecfc1b05c82b
sd x10, 0(x9)
li x10, 0xa1c0c0fe4503468c
sd x10, 8(x9)
li x10, 0x6822adcee7090925
sd x10, 16(x9)
li x10, 0x3f6faa6401b05f78
sd x10, 24(x9)
li x10, 0x8ac5e23571f1d63a
sd x10, 32(x9)
li x10, 0xaf8eeb67fa6f52df
sd x10, 40(x9)
li x10, 0xbf6fcb276ed38210
sd x10, 48(x9)
li x10, 0xa6f30d7432bd3fd2
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x18, 3
csrrw x16, frm, x18
mulhu x20, x16, x13
fmin.s f20, f19, f15
csrrs x16, fflags, x0
fcvt.s.wu f15, x13, dyn
csrrs x13, fflags, x0
mulh x18, x16, x18
li x13, 1 # SDModel boundary_value: integer boundary operand
divuw x18, x13, x20
fcvt.l.s x13, f18, rmm
csrrs x15, fflags, x0
fsgnj.s f17, f13, f16
csrrs x14, fflags, x0
li x13, -2147483648 # SDModel boundary_value: integer boundary operand
c.addw x14, x13
fsqrt.d f15, f13, dyn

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
