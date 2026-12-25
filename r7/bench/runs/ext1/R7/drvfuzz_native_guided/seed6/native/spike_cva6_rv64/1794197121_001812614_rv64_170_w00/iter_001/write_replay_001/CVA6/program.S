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
li x13, 0x55bcdfcbeb7664b3
li x14, 0xd6f816267896cd7a
li x15, 0x89c21697e5d4eaef
li x16, 0xbce7936f10d8f1e1
li x17, 0x12a716f8129c8395
li x18, 0xbf319b1a005a9103
li x19, 0xf3f503e1746c1937
li x20, 0x3a9aa900d71c1f14
li x8, 0xd9202794b14a6999
fmv.d.x f13, x8
li x8, 0x19b686de9f3bea21
fmv.d.x f14, x8
li x8, 0xec0093b3e6096e5
fmv.d.x f15, x8
li x8, 0x5fb036d3ee9f641f
fmv.d.x f16, x8
li x8, 0x28cb94e204ccf184
fmv.d.x f17, x8
li x8, 0x9a439dbc09053f35
fmv.d.x f18, x8
li x8, 0x24473df3d957a7f2
fmv.d.x f19, x8
li x8, 0xb7a73c7f12b4bc3c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe14ff88bab4cce05
sd x10, 0(x9)
li x10, 0xa6cd06e2fc01936d
sd x10, 8(x9)
li x10, 0xd8f92f423f4965d6
sd x10, 16(x9)
li x10, 0xcca9279793f97901
sd x10, 24(x9)
li x10, 0x899fe2c513fdfd4e
sd x10, 32(x9)
li x10, 0xbda2c3463255f920
sd x10, 40(x9)
li x10, 0x5463227300c57888
sd x10, 48(x9)
li x10, 0xdaed9bff661a2453
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffe1
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x65
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x27
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x54
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x66
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x7ff8000000000000
fmv.d.x f13, x8
li x8, 0xffffffff7fc00000
fmv.d.x f14, x8
li x8, 0xffffffff7f800001
fmv.d.x f15, x8
li x8, 0x7ff8000000000000
fmv.d.x f16, x8
li x8, 0x7ff0000000000001
fmv.d.x f17, x8
li x8, 0xffffffff00000001
fmv.d.x f18, x8
li x8, 0xffffffff7fc00000
fmv.d.x f19, x8
li x8, 0xffffffff7f800001
fmv.d.x f20, x8
li x8, 0x7f800001
li x9, 0x0
li x10, 0x8fffffc8
li x11, 0x8fffffac
li x12, 0x8fffffc8
li x13, 0x0
li x14, 0x11
li x15, 0x0
li x16, 0x11
li x17, 0xffffffff93f97901
li x18, 0x11
li x19, 0x0
li x20, 0x11
fsqrt.s f13, f13, rup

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
