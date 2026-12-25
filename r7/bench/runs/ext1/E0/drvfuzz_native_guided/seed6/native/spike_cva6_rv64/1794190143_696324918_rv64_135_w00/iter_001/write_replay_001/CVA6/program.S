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
li x13, 0xf513055cb8a1e60c
li x14, 0x3eda3170790a4c38
li x15, 0xe4f0bc94e2727d3c
li x16, 0xbf1e3e9428637193
li x17, 0xe3d4535a65de8232
li x18, 0x2f10a7038c2c5082
li x19, 0x4405a406c81d14df
li x20, 0xd0d20c70a1f8fb87
li x8, 0xf8e567e7526514ba
fmv.d.x f13, x8
li x8, 0xc6239322acd9fc2e
fmv.d.x f14, x8
li x8, 0xd42bdbbbd4f9eb7f
fmv.d.x f15, x8
li x8, 0x666c21694f42bdff
fmv.d.x f16, x8
li x8, 0x23515086df3a3a01
fmv.d.x f17, x8
li x8, 0x7e8b86bc2024e203
fmv.d.x f18, x8
li x8, 0x8afcfd60d02b7abb
fmv.d.x f19, x8
li x8, 0x299a290c746b555e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x56b5c00dc51868eb
sd x10, 0(x9)
li x10, 0xa1512ab6dd6031b3
sd x10, 8(x9)
li x10, 0xebaf92d5cc4e2b0c
sd x10, 16(x9)
li x10, 0x2d055192e070bd3b
sd x10, 24(x9)
li x10, 0xb43a560e888ec0e1
sd x10, 32(x9)
li x10, 0x1a504b5558219c1e
sd x10, 40(x9)
li x10, 0x68ad5f36a5944a7d
sd x10, 48(x9)
li x10, 0xac87e9a53c61deaa
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffeb
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffeb
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffe1
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xe
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x1e
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x36
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x5f
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffad
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0xffffffff7fc00000
fmv.d.x f13, x8
li x8, 0xfffffffffffff
fmv.d.x f14, x8
li x8, 0x1
fmv.d.x f15, x8
li x8, 0x7ff8000000000000
fmv.d.x f16, x8
li x8, 0x0
fmv.d.x f17, x8
li x8, 0x8000000000000000
fmv.d.x f18, x8
li x8, 0x8afcfd60d02b7abb
fmv.d.x f19, x8
li x8, 0xffffffff7fc00000
fmv.d.x f20, x8
li x8, 0x7ff8000000000000
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0x3
li x14, 0x3
li x15, 0x13
li x16, 0x7fffffffffffffff
li x17, 0x13
li x18, 0x2f10a7038c2c5082
li x19, 0x3
li x20, 0xd0d20c70a1f8fb87
csrrs x17, fflags, x0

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
