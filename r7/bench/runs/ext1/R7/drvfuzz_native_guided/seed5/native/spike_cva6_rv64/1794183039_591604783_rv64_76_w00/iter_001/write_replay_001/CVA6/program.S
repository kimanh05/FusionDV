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
li x13, 0x53a636f26e9bd9e8
li x14, 0xa74532e0ca6d4a1
li x15, 0x30c84b53cd50f704
li x16, 0xbd9a5d2bc60fe33e
li x17, 0xb51061b9106f4927
li x18, 0x3de1fedfaf68a8ca
li x19, 0x9cbbec64a1320dc1
li x20, 0xae3ebcff36d53c8e
li x8, 0x83dae1942291d369
fmv.d.x f13, x8
li x8, 0x10af2afcbe8ee1fe
fmv.d.x f14, x8
li x8, 0x4079c36f50cc5ffe
fmv.d.x f15, x8
li x8, 0xa77f381123a5edb2
fmv.d.x f16, x8
li x8, 0xba99d262c2828a8d
fmv.d.x f17, x8
li x8, 0xfb3a1d1da803ff6
fmv.d.x f18, x8
li x8, 0x69aaaa03686db2b3
fmv.d.x f19, x8
li x8, 0x981eb77635b74393
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xbfe08b38f996318d
sd x10, 0(x9)
li x10, 0x2396b263bb5e4405
sd x10, 8(x9)
li x10, 0x8c09595d426d94b9
sd x10, 16(x9)
li x10, 0x614e027cc0411615
sd x10, 24(x9)
li x10, 0xf6e967230517169f
sd x10, 32(x9)
li x10, 0x5f8c3d65968ba54c
sd x10, 40(x9)
li x10, 0x86208a9a2fab2798
sd x10, 48(x9)
li x10, 0x9f0ef4870c405650
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffbf
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x23
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x9
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x17
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x23
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x65
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x5f
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x27
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffff9a
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffff8a
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xe
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x83dae1942291d369
fmv.d.x f13, x8
li x8, 0xffffffff7fc00000
fmv.d.x f14, x8
li x8, 0xffffffff4f79dbf8
fmv.d.x f15, x8
li x8, 0xffffffff80e381d7
fmv.d.x f16, x8
li x8, 0xfffffffffffff
fmv.d.x f17, x8
li x8, 0xfb3a1d1da803ff6
fmv.d.x f18, x8
li x8, 0x1
fmv.d.x f19, x8
li x8, 0xffffffff7fc00000
fmv.d.x f20, x8
li x8, 0x7fc00000
li x9, 0x8fffffd8
li x10, 0x0
li x11, 0x8fffffa9
li x12, 0x0
li x13, 0x1
li x14, 0xffffffff80000000
li x15, 0x17
li x16, 0x0
li x17, 0x8000000000000010
li x18, 0x17
li x19, 0x7fffffffffffffff
li x20, 0x17
fsqrt.s f16, f15, dyn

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
