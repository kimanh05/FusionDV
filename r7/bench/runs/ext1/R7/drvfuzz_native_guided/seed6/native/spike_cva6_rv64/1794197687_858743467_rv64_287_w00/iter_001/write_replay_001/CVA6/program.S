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
li x13, 0x71b77fcff351e42
li x14, 0xc6bc5d6497f6b50e
li x15, 0x8fec1edbd5a0f159
li x16, 0x8cedd1b402a3004
li x17, 0x85825981a7f51ae2
li x18, 0x4d7eac68b008f363
li x19, 0x5e8d73091b16f459
li x20, 0x3b25b8a1de3a5fd5
li x8, 0x79f1f382d54bb19f
fmv.d.x f13, x8
li x8, 0x346c170063971f91
fmv.d.x f14, x8
li x8, 0x3e31d3abe002fc9f
fmv.d.x f15, x8
li x8, 0xf8fa31200268163c
fmv.d.x f16, x8
li x8, 0x3f1207484decfb57
fmv.d.x f17, x8
li x8, 0xe20b6a4918669c6d
fmv.d.x f18, x8
li x8, 0x8f4878b944807a4a
fmv.d.x f19, x8
li x8, 0xd2eca9f55274b0b5
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8d7785392e3c34ab
sd x10, 0(x9)
li x10, 0x9296272dcb67aa
sd x10, 8(x9)
li x10, 0xc7d40a90e72d8888
sd x10, 16(x9)
li x10, 0x175da2690919cc07
sd x10, 24(x9)
li x10, 0x913b4b68b04de448
sd x10, 32(x9)
li x10, 0xf81bd99382020897
sd x10, 40(x9)
li x10, 0x4d2a8a48d5ee9856
sd x10, 48(x9)
li x10, 0xa6edd750f0889b51
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x27
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x9
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x17
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffff8a
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x4031000000000000
fmv.d.x f13, x8
li x8, 0x7ff8000000000000
fmv.d.x f14, x8
li x8, 0x6e24f4d6895966f3
fmv.d.x f15, x8
li x8, 0x7ff8000000000000
fmv.d.x f16, x8
li x8, 0x7ff0000000000001
fmv.d.x f17, x8
li x8, 0xfffffffffffff
fmv.d.x f18, x8
li x8, 0xe4501c34834ea77c
fmv.d.x f19, x8
li x8, 0x1e60000000000000
fmv.d.x f20, x8
li x8, 0x6e24f4d6895966f3
li x9, 0x8fffffb2
li x10, 0x8fffffdb
li x11, 0x8fffffad
li x12, 0x8fffffdb
li x13, 0x11
li x14, 0x0
li x15, 0x0
li x16, 0x11
li x17, 0x11
li x18, 0x7fffffffffffffff
li x19, 0x0
li x20, 0x0
fdiv.d f19, f19, f15, rdn # Post data-sensitive cleanup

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
