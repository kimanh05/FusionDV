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
li x13, 0xc9317a91a25ab64
li x14, 0x3d62c9eed6285bd3
li x15, 0x33230a8dbbda5f62
li x16, 0xaab9bd3de1db9bf2
li x17, 0x80818ff4de90ac52
li x18, 0x81450e41317623eb
li x19, 0x94fa6b85d63c5f3
li x20, 0x172b7776887036f
li x8, 0x4491c607c2c7c438
fmv.d.x f13, x8
li x8, 0x3549ea418bd81a4
fmv.d.x f14, x8
li x8, 0xdff868209a1d8547
fmv.d.x f15, x8
li x8, 0x7cf0239840496db4
fmv.d.x f16, x8
li x8, 0x97190021abb3bde5
fmv.d.x f17, x8
li x8, 0xd86e0d1874578788
fmv.d.x f18, x8
li x8, 0xc9dffa361dac0f5b
fmv.d.x f19, x8
li x8, 0xcdee629f77b24764
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc9c7092848f909f0
sd x10, 0(x9)
li x10, 0x11b796034b662d80
sd x10, 8(x9)
li x10, 0xdeed5521566a45f8
sd x10, 16(x9)
li x10, 0xb33d0e2b8636b661
sd x10, 24(x9)
li x10, 0xbb502ae9dc532a69
sd x10, 32(x9)
li x10, 0xd9eb43c43e925077
sd x10, 40(x9)
li x10, 0xd33bf1cf1ee884a5
sd x10, 48(x9)
li x10, 0xbe3925602d1f4510
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x9
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x9
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x66
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffb7
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x36
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xe
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffeb
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x1e
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x1f
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0xffffffff00000000
fmv.d.x f13, x8
li x8, 0x7ff8000000000000
fmv.d.x f14, x8
li x8, 0x0
fmv.d.x f15, x8
li x8, 0x5555555555555555
fmv.d.x f16, x8
li x8, 0xffffffff80000000
fmv.d.x f17, x8
li x8, 0x7ff8000000000000
fmv.d.x f18, x8
li x8, 0x404c45ce55c92646
fmv.d.x f19, x8
li x8, 0xffffffff4f800000
fmv.d.x f20, x8
li x8, 0x0
li x9, 0x8fffffb9
li x10, 0x8fffffa9
li x11, 0x8fffffbf
li x12, 0x8fffffbb
li x13, 0x0
li x14, 0x11
li x15, 0x0
li x16, 0x11
li x17, 0x11
li x18, 0xffffffffffffffff
li x19, 0x11
li x20, 0x11
fsqrt.s f15, f19, rmm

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
