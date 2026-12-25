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
li x13, 0xcb1ef4d2194a06cb
li x14, 0x4b9f84f61c14753a
li x15, 0x732017fb322c518
li x16, 0x876ed959be28ba9b
li x17, 0xb901dc2780012311
li x18, 0xee916aa1cbdffbb7
li x19, 0x1dbe8533c994d782
li x20, 0x64138807e5658e1c
li x8, 0x54a2cfddb42bca81
fmv.d.x f13, x8
li x8, 0x1377f7ccc5a46ff4
fmv.d.x f14, x8
li x8, 0x65ae95dd6f4913bb
fmv.d.x f15, x8
li x8, 0x8fc84a7ac2091529
fmv.d.x f16, x8
li x8, 0x68461ed4aecc19f2
fmv.d.x f17, x8
li x8, 0x5361fee382821ab1
fmv.d.x f18, x8
li x8, 0x9557ba3f75051073
fmv.d.x f19, x8
li x8, 0x778eee8b6c0a3d70
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xfa23b6a671c94c4b
sd x10, 0(x9)
li x10, 0xbd0b378c29d2810a
sd x10, 8(x9)
li x10, 0x78ab27be769ea897
sd x10, 16(x9)
li x10, 0x1a67b0a0ee84fab2
sd x10, 24(x9)
li x10, 0xc4215c178e833b4
sd x10, 32(x9)
li x10, 0x4c72f6c139f67cbc
sd x10, 40(x9)
li x10, 0x1da85dc9a7381a3c
sd x10, 48(x9)
li x10, 0xe0606adcce988f0d
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x23
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x29
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x37
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffa8
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x27
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffc1
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffc1
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffa8
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0xffffffff7fc00000
fmv.d.x f13, x8
li x8, 0xffffffff7fc00000
fmv.d.x f14, x8
li x8, 0x4030000000000000
fmv.d.x f15, x8
li x8, 0x8fc84a7ac2091529
fmv.d.x f16, x8
li x8, 0x65ae95dd6f4913bb
fmv.d.x f17, x8
li x8, 0x7ff8000000000000
fmv.d.x f18, x8
li x8, 0xffffffffbf800000
fmv.d.x f19, x8
li x8, 0x7ff8000000000000
fmv.d.x f20, x8
li x8, 0x7ff0000000000001
li x9, 0x8fffffdb
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0x10
li x14, 0x10
li x15, 0x10
li x16, 0xfffffffffffffff0
li x17, 0x8000000000000000
li x18, 0x8000000000000000
li x19, 0x10
li x20, 0x7fffffffffffffff
fdiv.s f19, f15, f17, rtz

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
