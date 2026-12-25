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
li x13, 0xd511f854fcfac39c
li x14, 0xa77582a0a702e180
li x15, 0xbcd7e6b50715cc6c
li x16, 0x849fc6068d03d2b5
li x17, 0x7dada10294306564
li x18, 0xa4b09d91e49dd9b3
li x19, 0x6d61c717dd49f134
li x20, 0x997e52e72a936e9e
li x8, 0x727b8839d4270449
fmv.d.x f13, x8
li x8, 0xf5da69b569cf4740
fmv.d.x f14, x8
li x8, 0xa5531ba769c1ee3b
fmv.d.x f15, x8
li x8, 0xe0471a1e91e2c4ae
fmv.d.x f16, x8
li x8, 0xcf98899b562be82c
fmv.d.x f17, x8
li x8, 0x548e92e2baebf55d
fmv.d.x f18, x8
li x8, 0xcb383c91bd96a18e
fmv.d.x f19, x8
li x8, 0x8d86f261fd1963a7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb2399aaa4f8c3597
sd x10, 0(x9)
li x10, 0x3f8a18f2b82cb654
sd x10, 8(x9)
li x10, 0x4c7b73c1e001207b
sd x10, 16(x9)
li x10, 0xcc2d58f8abac9f2f
sd x10, 24(x9)
li x10, 0xc206676d777e511a
sd x10, 32(x9)
li x10, 0xe1b60afac20311ee
sd x10, 40(x9)
li x10, 0x2cc5e6c37271b9f5
sd x10, 48(x9)
li x10, 0xe5f3cda6941e9b18
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffff9a
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x54
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffff8a
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffc1
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffe1
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x1e
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x727b8839d4270449
fmv.d.x f13, x8
li x8, 0xffffffff7fc00000
fmv.d.x f14, x8
li x8, 0xa5531ba769c1ee3b
fmv.d.x f15, x8
li x8, 0xe0471a1e91e2c4ae
fmv.d.x f16, x8
li x8, 0x7ff0000000000001
fmv.d.x f17, x8
li x8, 0x548e92e2baebf55d
fmv.d.x f18, x8
li x8, 0xcb383c91bd96a18e
fmv.d.x f19, x8
li x8, 0x8d86f261fd1963a7
fmv.d.x f20, x8
li x8, 0x7fc00000
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0xd511f854fcfac39c
li x14, 0x0
li x15, 0xc318194af8ea3395
li x16, 0x11
li x17, 0x0
li x18, 0xfffffffffffffb9f
li x19, 0xffffffffffffffef
li x20, 0x11
fdiv.s f13, f16, f18, rtz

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
