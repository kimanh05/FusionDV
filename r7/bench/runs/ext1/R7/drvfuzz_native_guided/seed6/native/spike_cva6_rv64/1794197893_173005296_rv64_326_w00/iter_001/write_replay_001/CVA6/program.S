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
li x13, 0x1b0f970e9fc7d41f
li x14, 0x30d631d0a2bcbf16
li x15, 0x19b8bdd8e1c2af0c
li x16, 0xa0dde5b2af4717b
li x17, 0x300b488b67def18
li x18, 0x9421f2dd84a7b923
li x19, 0x58193b290a8031d6
li x20, 0x7c56b9c4dd39671a
li x8, 0x3ef1888239f857f2
fmv.d.x f13, x8
li x8, 0x901fed9579d5e8e5
fmv.d.x f14, x8
li x8, 0x6e0aa67cf7e3c77
fmv.d.x f15, x8
li x8, 0x5fbff7b2b75106fa
fmv.d.x f16, x8
li x8, 0xec634564c8dad03b
fmv.d.x f17, x8
li x8, 0xdaba732319829b98
fmv.d.x f18, x8
li x8, 0x8613ee8c24268cc1
fmv.d.x f19, x8
li x8, 0x7e20b034f18e835c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x120a68a3c5dc792c
sd x10, 0(x9)
li x10, 0xa6517e9fd982f02b
sd x10, 8(x9)
li x10, 0xedeb406798915af9
sd x10, 16(x9)
li x10, 0xf62e72ef40d384ef
sd x10, 24(x9)
li x10, 0xf58760744b6e80d6
sd x10, 32(x9)
li x10, 0xab1c5716c8758208
sd x10, 40(x9)
li x10, 0x1bff1e0fb5813a3
sd x10, 48(x9)
li x10, 0x733af388533afa2
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffa3
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffeb
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x6e
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x57
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffa3
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffbf
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x7
sb x9, 0(x8)
li x8, 0x639ac7dd9ef444d7
fmv.d.x f13, x8
li x8, 0xf09bddf1ccecb01c
fmv.d.x f14, x8
li x8, 0x4abf7374b5cafde8
fmv.d.x f15, x8
li x8, 0x1
fmv.d.x f16, x8
li x8, 0xfffffffffffff
fmv.d.x f17, x8
li x8, 0x8000000000000001
fmv.d.x f18, x8
li x8, 0xca802f7b48ab3972
fmv.d.x f19, x8
li x8, 0xffffffff7fc00000
fmv.d.x f20, x8
li x8, 0x4abf7374b5cafde8
li x9, 0x8fffffc7
li x10, 0x0
li x11, 0x8fffffc5
li x12, 0x8fffffd9
li x13, 0x11
li x14, 0xffffffffffffffef
li x15, 0xffffffffffffffff
li x16, 0x0
li x17, 0x11
li x18, 0xffffffffffffffff
li x19, 0x0
li x20, 0x11
fdiv.d f18, f13, f15, rup # Post data-sensitive cleanup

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
