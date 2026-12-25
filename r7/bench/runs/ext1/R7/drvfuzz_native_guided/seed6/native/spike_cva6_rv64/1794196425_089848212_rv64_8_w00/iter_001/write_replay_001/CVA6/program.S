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
li x13, 0x7ae5d0f2d1a0e77c
li x14, 0x972383695b92aa48
li x15, 0xf086568cae491ade
li x16, 0x895b4938ff4206cc
li x17, 0x419450d27b41425b
li x18, 0x3b288314ef94610e
li x19, 0x14bbfbc4f4d41121
li x20, 0xd32a17e57ad6c3f0
li x8, 0x819e43bc4bfe0e68
fmv.d.x f13, x8
li x8, 0xa7798244cd98f0f1
fmv.d.x f14, x8
li x8, 0xe7b22a2c96f49830
fmv.d.x f15, x8
li x8, 0x4ba88b76f4c1f9d6
fmv.d.x f16, x8
li x8, 0xf967c6cfa11007ef
fmv.d.x f17, x8
li x8, 0x88f97ef907bad232
fmv.d.x f18, x8
li x8, 0xdeb897c0bfc755b
fmv.d.x f19, x8
li x8, 0x35f3dae855631f02
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd377bf12c605de4c
sd x10, 0(x9)
li x10, 0x6b9cdf08038767ac
sd x10, 8(x9)
li x10, 0x7c047c6235d89b58
sd x10, 16(x9)
li x10, 0x58877582b8f28092
sd x10, 24(x9)
li x10, 0x1e8ee3bc23cbda7f
sd x10, 32(x9)
li x10, 0x856778a96f2edae2
sd x10, 40(x9)
li x10, 0x95bba1d470f15632
sd x10, 48(x9)
li x10, 0x1cea5d411ba83e70
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffbf
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x23
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x1e
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffa8
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x819e43bc4bfe0e68
fmv.d.x f13, x8
li x8, 0xffffffff7fc00000
fmv.d.x f14, x8
li x8, 0xffffffff5fff18b7
fmv.d.x f15, x8
li x8, 0x4ba88b76f4c1f9d6
fmv.d.x f16, x8
li x8, 0x7ff0000000000001
fmv.d.x f17, x8
li x8, 0xffffffff006185b6
fmv.d.x f18, x8
li x8, 0xdeb897c0bfc755b
fmv.d.x f19, x8
li x8, 0x35f3dae855631f02
fmv.d.x f20, x8
li x8, 0x5fff18b7
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0x7ae5d0f2d1a0e77c
li x14, 0x7fffffff
li x15, 0x8f69a97351b6e523
li x16, 0x895b4938ff4206cc
li x17, 0x1
li x18, 0x7ff0000000000001
li x19, 0x14bbfbc4f4d41121
li x20, 0x11
fdiv.s f18, f18, f15, dyn # Post data-sensitive cleanup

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
