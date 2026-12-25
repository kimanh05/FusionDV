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
li x13, 0xf7ca693689b420c4
li x14, 0xd32bdd067d875a34
li x15, 0x8e385480920d5e97
li x16, 0xeca4c59b83f3bf84
li x17, 0xa543b8376716627a
li x18, 0x2cc61d80c433ecae
li x19, 0xfab84806d4a5a66b
li x20, 0x6991f7124dacfd7f
li x8, 0xe9ff88dcfb44f26f
fmv.d.x f13, x8
li x8, 0xb27f9ced5d2afada
fmv.d.x f14, x8
li x8, 0x36e7335929028e44
fmv.d.x f15, x8
li x8, 0xaa7dd896210e9513
fmv.d.x f16, x8
li x8, 0x413369b05ea7d1ff
fmv.d.x f17, x8
li x8, 0xa544e2730bc2295f
fmv.d.x f18, x8
li x8, 0xcb118f9c84b8140a
fmv.d.x f19, x8
li x8, 0xe5ef5a76e241664f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xbcff94360d7e0c1c
sd x10, 0(x9)
li x10, 0xae290cffb6d81e55
sd x10, 8(x9)
li x10, 0x2eabac97cb1c154
sd x10, 16(x9)
li x10, 0x31ca84c8168459d6
sd x10, 24(x9)
li x10, 0xd9371a012af94c88
sd x10, 32(x9)
li x10, 0xa6b30714a213452e
sd x10, 40(x9)
li x10, 0xb88c5684a2566a55
sd x10, 48(x9)
li x10, 0xd7e919a612241b16
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x36
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x1e
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x54
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffc1
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x37
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x14
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0xe9ff88dcfb44f26f
fmv.d.x f13, x8
li x8, 0x8000000000000000
fmv.d.x f14, x8
li x8, 0xfffffffffffff
fmv.d.x f15, x8
li x8, 0x8000000000000000
fmv.d.x f16, x8
li x8, 0x1
fmv.d.x f17, x8
li x8, 0xffffffffffc00000
fmv.d.x f18, x8
li x8, 0xfffffffffffff
fmv.d.x f19, x8
li x8, 0xffffffffffc00000
fmv.d.x f20, x8
li x8, 0x0
li x9, 0x0
li x10, 0x0
li x11, 0x8fffffcd
li x12, 0x0
li x13, 0x12
li x14, 0xffffffffffffffff
li x15, 0x11000
li x16, 0x12
li x17, 0x12
li x18, 0x12
li x19, 0x12
li x20, 0xffffffffffffffff
fsqrt.d f20, f15, rup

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
