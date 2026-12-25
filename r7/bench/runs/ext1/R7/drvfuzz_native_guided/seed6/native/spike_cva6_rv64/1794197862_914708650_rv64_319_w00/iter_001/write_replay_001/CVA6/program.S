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
li x13, 0x53b9259b4b441e7f
li x14, 0xaa47c85b5c3223aa
li x15, 0xeae2e068bdb32b64
li x16, 0x9bdc8aa83cdce11e
li x17, 0x75c92d84bfdce056
li x18, 0x195aa4f9f5b55378
li x19, 0x6cbdde3a4848ddb7
li x20, 0x54225d95d82a4b78
li x8, 0xd63f43195f544f9c
fmv.d.x f13, x8
li x8, 0x9d9290d8e69124aa
fmv.d.x f14, x8
li x8, 0x2285f9613a61180b
fmv.d.x f15, x8
li x8, 0x5a2091a36b8cfb14
fmv.d.x f16, x8
li x8, 0x331c5816fe8f5a27
fmv.d.x f17, x8
li x8, 0xae75554966b89829
fmv.d.x f18, x8
li x8, 0x750e2f71dbf1f550
fmv.d.x f19, x8
li x8, 0x36c6bbc80e319ccb
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7f1687b7e78bc6e3
sd x10, 0(x9)
li x10, 0x4bcd4a22aa7273f8
sd x10, 8(x9)
li x10, 0xe03108d81de208c3
sd x10, 16(x9)
li x10, 0xb581247132e4ae71
sd x10, 24(x9)
li x10, 0x8ba9a7446a656804
sd x10, 32(x9)
li x10, 0x7c740c587875fa4b
sd x10, 40(x9)
li x10, 0x5c77a821c6cff538
sd x10, 48(x9)
li x10, 0xbd1c055d73c1a41f
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffb7
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffae
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x65
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x1f
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffc1
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0xffffffff7fc00000
fmv.d.x f13, x8
li x8, 0xffffffff7fc00000
fmv.d.x f14, x8
li x8, 0xffffffffaaaaaaaa
fmv.d.x f15, x8
li x8, 0x750e2f71dbf1f550
fmv.d.x f16, x8
li x8, 0xffffffff3f800000
fmv.d.x f17, x8
li x8, 0xffffffff007fffff
fmv.d.x f18, x8
li x8, 0xffffffffaaaaaaaa
fmv.d.x f19, x8
li x8, 0x7ff8000000000000
fmv.d.x f20, x8
li x8, 0x7ff8000000000000
li x9, 0x8fffffb2
li x10, 0x0
li x11, 0x8fffffd9
li x12, 0x0
li x13, 0xffffffffe78bc6e4
li x14, 0x0
li x15, 0x7fffffffffffffff
li x16, 0x7fffffffffffffff
li x17, 0x15
li x18, 0x0
li x19, 0xffffffffaaaaaaaa
li x20, 0x15
fdiv.s f15, f16, f19, dyn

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
