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
li x13, 0x8b98eb7b26b69fb2
li x14, 0x6bc3e402bbf290ec
li x15, 0xea831dec34b7ef9
li x16, 0x416535795c802739
li x17, 0x63da5a79b5f7b50f
li x18, 0x948eb165eb9199a0
li x19, 0x88b31cca91ecf205
li x20, 0xf3f0d25c948b9628
li x8, 0x730efb7c6b6c4f89
fmv.d.x f13, x8
li x8, 0xde3535f1864fedf7
fmv.d.x f14, x8
li x8, 0x857741892411381d
fmv.d.x f15, x8
li x8, 0x106c00358487010
fmv.d.x f16, x8
li x8, 0xcdd9e2d964a507ee
fmv.d.x f17, x8
li x8, 0xbb9f227e2d239cc9
fmv.d.x f18, x8
li x8, 0xf3709ab5ccb699cf
fmv.d.x f19, x8
li x8, 0xf39ac834dd1501fb
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4eded671dcb92f8
sd x10, 0(x9)
li x10, 0xd48b7dda9dc2df83
sd x10, 8(x9)
li x10, 0x11172686e23f0fe2
sd x10, 16(x9)
li x10, 0x6291932db7221d04
sd x10, 24(x9)
li x10, 0x43cdc10d6f4b5317
sd x10, 32(x9)
li x10, 0x46134cf99f6ee8f1
sd x10, 40(x9)
li x10, 0x9decb77700baa068
sd x10, 48(x9)
li x10, 0xb051a12b7db545f5
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xf
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x26
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x17
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffb7
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x17
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffc1
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x6e
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffb7
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0xffffffff7fc00000
fmv.d.x f13, x8
li x8, 0xffffffff7f800001
fmv.d.x f14, x8
li x8, 0x7ff8000000000000
fmv.d.x f15, x8
li x8, 0x7ff8000000000000
fmv.d.x f16, x8
li x8, 0x7ff8000000000000
fmv.d.x f17, x8
li x8, 0xffffffff7f800001
fmv.d.x f18, x8
li x8, 0xffffffff7fc00000
fmv.d.x f19, x8
li x8, 0xffffffff4f7fffff
fmv.d.x f20, x8
li x8, 0x7f800001
li x9, 0x0
li x10, 0x8fffffb8
li x11, 0x0
li x12, 0x0
li x13, 0x11
li x14, 0x11
li x15, 0xaaaaaaaaaaaaaaaa
li x16, 0x0
li x17, 0x7ffff84f
li x18, 0xfffffffffffffabe
li x19, 0x7fffffff
li x20, 0xaaaaaaaaaaaaae2c
fsqrt.s f17, f16, rtz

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
