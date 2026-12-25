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
li x13, 0x8bf107e973801503
li x14, 0x418add7d76811aa4
li x15, 0xc0206d6fcbb0a007
li x16, 0xe8edb2d07c07b289
li x17, 0x896836feaf9d3798
li x18, 0x965cfdae70189ff3
li x19, 0xe371b199491271a1
li x20, 0x8c23f4d78eecf496
li x8, 0x61f3ebb266323137
fmv.d.x f13, x8
li x8, 0x616126a212a77f7b
fmv.d.x f14, x8
li x8, 0x4284871160fe6b73
fmv.d.x f15, x8
li x8, 0xb4a15ac5a8c08d80
fmv.d.x f16, x8
li x8, 0x495a2cda2968c3fb
fmv.d.x f17, x8
li x8, 0xaa04cb765c86feb5
fmv.d.x f18, x8
li x8, 0xee998c3b0e1f8b04
fmv.d.x f19, x8
li x8, 0x4f9c99e6af357e03
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4e885a57bc9d7053
sd x10, 0(x9)
li x10, 0xdb7d555e7cc551d5
sd x10, 8(x9)
li x10, 0x81e7032620f7b9a3
sd x10, 16(x9)
li x10, 0xfc9c119bc80e2bc3
sd x10, 24(x9)
li x10, 0xf82338e355030483
sd x10, 32(x9)
li x10, 0x8e3ca7307e516756
sd x10, 40(x9)
li x10, 0xc743fa2b77ea512d
sd x10, 48(x9)
li x10, 0xc2af018d4d2fc551
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x57
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffa3
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x26
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xe
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x23
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0xffffffffdeffe000
fmv.d.x f13, x8
li x8, 0x7ff8000000000000
fmv.d.x f14, x8
li x8, 0xffffffff007fffff
fmv.d.x f15, x8
li x8, 0x7ff8000000000000
fmv.d.x f16, x8
li x8, 0x1
fmv.d.x f17, x8
li x8, 0xffffffff7fc00000
fmv.d.x f18, x8
li x8, 0x6e98074f41807e9d
fmv.d.x f19, x8
li x8, 0xffffffff00000001
fmv.d.x f20, x8
li x8, 0x1
li x9, 0x8fffffb0
li x10, 0x8fffffb3
li x11, 0x0
li x12, 0x8fffffb1
li x13, 0x8000000000000000
li x14, 0x11
li x15, 0x0
li x16, 0x11
li x17, 0xffffffffffffffe1
li x18, 0xf878787878787879
li x19, 0x11
li x20, 0x11
fdiv.s f17, f17, f15, rup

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
