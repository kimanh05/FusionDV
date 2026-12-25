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
li x13, 0x6c795d3effddbcd3
li x14, 0x692c9cf789537075
li x15, 0x19f6119261c755d1
li x16, 0xd1a17ae640ed9941
li x17, 0x14d422197eefe481
li x18, 0xa0765bc2d194cba
li x19, 0x393e1f2dd6223d8e
li x20, 0x2f1293c7b854b689
li x8, 0xf07ec1908864dc52
fmv.d.x f13, x8
li x8, 0x749da14a37d7b8c1
fmv.d.x f14, x8
li x8, 0xdf201ca5b35961a2
fmv.d.x f15, x8
li x8, 0xa9fd76cf260258e4
fmv.d.x f16, x8
li x8, 0xa0c69c57dd4dedc7
fmv.d.x f17, x8
li x8, 0xfcc219d0d968b9b8
fmv.d.x f18, x8
li x8, 0xfbeca7fae992308f
fmv.d.x f19, x8
li x8, 0xc7b9dc9faffa2304
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x59578396831167de
sd x10, 0(x9)
li x10, 0xb74ea9cdb3139d15
sd x10, 8(x9)
li x10, 0x7836c9165e50d913
sd x10, 16(x9)
li x10, 0xdc0940cda93f7dde
sd x10, 24(x9)
li x10, 0xd74098e8994628f9
sd x10, 32(x9)
li x10, 0xbb13b6913ca50b42
sd x10, 40(x9)
li x10, 0x1f15df9dcb23e95a
sd x10, 48(x9)
li x10, 0x7a584a2df231754c
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x57
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffb7
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x36
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x9
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x23
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x1f
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x83646ea817ed1555
fmv.d.x f13, x8
li x8, 0xffffffff00000001
fmv.d.x f14, x8
li x8, 0xffffffff007fffff
fmv.d.x f15, x8
li x8, 0x1
fmv.d.x f16, x8
li x8, 0xffffffff7fc00000
fmv.d.x f17, x8
li x8, 0xcec0bf3eb8ea54a
fmv.d.x f18, x8
li x8, 0xffffffff17e28bdd
fmv.d.x f19, x8
li x8, 0x7ff8000000000000
fmv.d.x f20, x8
li x8, 0x83646ea817ed1555
li x9, 0x0
li x10, 0x8fffffb1
li x11, 0x8fffffae
li x12, 0x8fffffb8
li x13, 0x1f
li x14, 0x1f
li x15, 0x59578396831167de
li x16, 0x0
li x17, 0x1
li x18, 0x1f
li x19, 0x1
li x20, 0xffffffffffffffda
fdiv.d f13, f18, f13, dyn # Post data-sensitive cleanup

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
