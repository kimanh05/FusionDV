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
li x13, 0x9735dc026ca48050
li x14, 0xe3e3c78da05e1c55
li x15, 0x8145397aac93332a
li x16, 0x820f19cb4c0ff821
li x17, 0xf61c78a69fa91281
li x18, 0xd33e8923369c33f5
li x19, 0x55c2c6db8adc0dd0
li x20, 0x3222a646a8f3a547
li x8, 0x5a1108e6fa42d940
fmv.d.x f13, x8
li x8, 0xceac84dae761dc89
fmv.d.x f14, x8
li x8, 0x11bcb45b12cd99bf
fmv.d.x f15, x8
li x8, 0xb470f471854e02f1
fmv.d.x f16, x8
li x8, 0x6ef862f8f80a997c
fmv.d.x f17, x8
li x8, 0x4df9537af7485d9d
fmv.d.x f18, x8
li x8, 0x5c94900d1ca6a0c1
fmv.d.x f19, x8
li x8, 0x2ff8d91ecdd9a4a8
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7968a774754b7d61
sd x10, 0(x9)
li x10, 0xc40594972bee175b
sd x10, 8(x9)
li x10, 0xddebe1ee95f955cb
sd x10, 16(x9)
li x10, 0xf774ba15a76e19db
sd x10, 24(x9)
li x10, 0x6cb2b3e2c2a2e5e3
sd x10, 32(x9)
li x10, 0x6100edc2ea9bc47e
sd x10, 40(x9)
li x10, 0x3fdf638c76848bc6
sd x10, 48(x9)
li x10, 0x282a6cf17f9cbc75
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x5b
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x17
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffe1
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffeb
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x6e
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x28
sb x9, 0(x8)
li x8, 0x7fffffff007fffff
fmv.d.x f13, x8
li x8, 0xbff0000000000000
fmv.d.x f14, x8
li x8, 0xffffffff7fc00000
fmv.d.x f15, x8
li x8, 0xb470f471854e02f1
fmv.d.x f16, x8
li x8, 0xffffffff007fffff
fmv.d.x f17, x8
li x8, 0x7ff8000000000000
fmv.d.x f18, x8
li x8, 0xffffffff7fc00000
fmv.d.x f19, x8
li x8, 0xffffffff807fffff
fmv.d.x f20, x8
li x8, 0x1
li x9, 0x0
li x10, 0x0
li x11, 0x8fffffa8
li x12, 0x0
li x13, 0x1
li x14, 0x1
li x15, 0x8145397aac93332a
li x16, 0xffffffff89000000
li x17, 0x1
li x18, 0x1
li x19, 0x1
li x20, 0xffffffffffffffff
csrrs x16, fflags, x0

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
