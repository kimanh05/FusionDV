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
li x13, 0x50bfb30db3baf05e
li x14, 0xa5c834a75f450b59
li x15, 0x1f90abbc40211fa
li x16, 0xcbdb5e5e810fd1f9
li x17, 0x2c71d64ad3944f2e
li x18, 0x6dd21178e7e30aac
li x19, 0x73b5802955131fe8
li x20, 0x91433e347698c0b7
li x8, 0xcb4351062a0a074c
fmv.d.x f13, x8
li x8, 0x8fed65bd1527de25
fmv.d.x f14, x8
li x8, 0x76c211d0fba648f6
fmv.d.x f15, x8
li x8, 0x55abb3204071f125
fmv.d.x f16, x8
li x8, 0x56a62e75afd7f5b9
fmv.d.x f17, x8
li x8, 0xfb1d1bbae9124ca8
fmv.d.x f18, x8
li x8, 0xa101eb3fe895340
fmv.d.x f19, x8
li x8, 0xb5f020cacddcae4c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x22788bda9f64c76f
sd x10, 0(x9)
li x10, 0xd2ddaf1157c6e027
sd x10, 8(x9)
li x10, 0xbdb4fac7fa960557
sd x10, 16(x9)
li x10, 0x1bbd5d1f9f73cfeb
sd x10, 24(x9)
li x10, 0x34c9b238a2fb9854
sd x10, 32(x9)
li x10, 0xf391ac8d7c4d1857
sd x10, 40(x9)
li x10, 0x88259472fbc1e920
sd x10, 48(x9)
li x10, 0x28b04824f44625a
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x27
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x57
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x57
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffeb
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x1f
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x54
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x57
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffc1
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x2
sb x9, 0(x8)
li x8, 0xcb4351062a0a074c
fmv.d.x f13, x8
li x8, 0x8fed65bd1527de25
fmv.d.x f14, x8
li x8, 0x76c211d0fba648f6
fmv.d.x f15, x8
li x8, 0x55abb3204071f125
fmv.d.x f16, x8
li x8, 0x8206706dd05717c1
fmv.d.x f17, x8
li x8, 0x4bf30cd98b41d75d
fmv.d.x f18, x8
li x8, 0xa101eb3fe895340
fmv.d.x f19, x8
li x8, 0xfff0000000000000
fmv.d.x f20, x8
li x8, 0x8206706dd05717c1
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0xaaaaaaaaaa000000
li x14, 0xffffffffffffffff
li x15, 0x10
li x16, 0xffffffff80000000
li x17, 0xffffffff80000000
li x18, 0x33baf05e
li x19, 0x5555555555555555
li x20, 0x91433e347698c0b7
csrrs x19, fflags, x0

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
