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
li x13, 0x1ef5557ec1e7d60f
li x14, 0x676580690971094
li x15, 0xcb877763b00d3df7
li x16, 0x2466f6ba5930e95
li x17, 0xa6ce7bfca8ecd4e4
li x18, 0x8b064635b6950191
li x19, 0xc5f87a66456f3b8
li x20, 0x1440af240c4d268d
li x8, 0x201c85f03ae8eb24
fmv.d.x f13, x8
li x8, 0x6f85186ab034fc86
fmv.d.x f14, x8
li x8, 0x6ecc8fa9b24f4bcf
fmv.d.x f15, x8
li x8, 0x9595ed515202fdd3
fmv.d.x f16, x8
li x8, 0x29722391d55ac48c
fmv.d.x f17, x8
li x8, 0xe0a68e1a1421af02
fmv.d.x f18, x8
li x8, 0xf560f98f0b5496f1
fmv.d.x f19, x8
li x8, 0xb969770fc3b65283
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xea27e7983deecfaa
sd x10, 0(x9)
li x10, 0x9254a15339ab5253
sd x10, 8(x9)
li x10, 0xbfaecf04df2c07b6
sd x10, 16(x9)
li x10, 0xacf8b948772e9474
sd x10, 24(x9)
li x10, 0xcfe5dd62e7436534
sd x10, 32(x9)
li x10, 0xc5d1e5ee6c6781f9
sd x10, 40(x9)
li x10, 0x3c42ec9d4bdc965c
sd x10, 48(x9)
li x10, 0xba6c55a4d3ee6c1f
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x27
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x54
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffae
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffbf
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x65
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x1f
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x201c85f03ae8eb24
fmv.d.x f13, x8
li x8, 0x20559e7118bc47dd
fmv.d.x f14, x8
li x8, 0x6ecc8fa9b24f4bcf
fmv.d.x f15, x8
li x8, 0x7fefffffffffffff
fmv.d.x f16, x8
li x8, 0x496137350e03f5be
fmv.d.x f17, x8
li x8, 0x7ff8000000000000
fmv.d.x f18, x8
li x8, 0x0
fmv.d.x f19, x8
li x8, 0xffffffff7fc00000
fmv.d.x f20, x8
li x8, 0x496137350e03f5be
li x9, 0x0
li x10, 0x8fffffe0
li x11, 0x0
li x12, 0x8fffffac
li x13, 0x5
li x14, 0x41e7d60f
li x15, 0xffffffffffffffff
li x16, 0x0
li x17, 0xffffffff80000000
li x18, 0x5
li x19, 0xffffffffffffffff
li x20, 0x5
fdiv.d f15, f14, f17, rup # Post data-sensitive cleanup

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
