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
li x13, 0xdede0b1513983ae9
li x14, 0x93c11c12d5ca3e54
li x15, 0xef6240e4df131759
li x16, 0x92eff0fb216e80da
li x17, 0x21fca4cd8f56d47
li x18, 0xed11b68732b80aac
li x19, 0xe60324273032e970
li x20, 0xdd88206ce579d170
li x8, 0x76a6937531e95427
fmv.d.x f13, x8
li x8, 0xd78471a3a9fc4d10
fmv.d.x f14, x8
li x8, 0x607bac6dce492b4b
fmv.d.x f15, x8
li x8, 0x13e09f54ffac24d2
fmv.d.x f16, x8
li x8, 0x25bf00210e2ce6f8
fmv.d.x f17, x8
li x8, 0xf51f0bc77f7c7b8d
fmv.d.x f18, x8
li x8, 0x6fb92006868417e2
fmv.d.x f19, x8
li x8, 0x595ce8ea8d50d65f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6225a8b798c91d12
sd x10, 0(x9)
li x10, 0x6ba4fa3cf3fac070
sd x10, 8(x9)
li x10, 0xed889d09b1adc4b7
sd x10, 16(x9)
li x10, 0x633bbf589bc4778c
sd x10, 24(x9)
li x10, 0x3050fc315fe9675f
sd x10, 32(x9)
li x10, 0x87d93c8c4e1ccb66
sd x10, 40(x9)
li x10, 0x89af891ed8cc4564
sd x10, 48(x9)
li x10, 0xf17572b347df314a
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffb7
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffa8
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffb7
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffad
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x9
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffbf
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x5f
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x5f
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x66
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x1e
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x76a6937531e95427
fmv.d.x f13, x8
li x8, 0xa6b3b2e80b61470e
fmv.d.x f14, x8
li x8, 0x4c30493ceb20487e
fmv.d.x f15, x8
li x8, 0x6fb92006868417e2
fmv.d.x f16, x8
li x8, 0x7ff0000000000001
fmv.d.x f17, x8
li x8, 0xf51f0bc77f7c7b8d
fmv.d.x f18, x8
li x8, 0x6fb92006868417e2
fmv.d.x f19, x8
li x8, 0x595ce8ea8d50d65f
fmv.d.x f20, x8
li x8, 0xa6b3b2e80b61470e
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0xdede0b1513983ae9
li x14, 0x7fffffff
li x15, 0x908dbf1b20ece8a8
li x16, 0x92eff0fb216e80da
li x17, 0x1
li x18, 0x7ff0000000000001
li x19, 0xe60324273032e970
li x20, 0x11
fdiv.d f19, f15, f14, dyn # Post data-sensitive cleanup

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
