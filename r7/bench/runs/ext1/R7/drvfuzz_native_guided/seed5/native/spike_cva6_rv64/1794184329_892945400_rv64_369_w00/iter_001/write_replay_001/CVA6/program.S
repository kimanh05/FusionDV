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
li x13, 0x1e5b4d0bfe95e725
li x14, 0xe18d00575e9c6828
li x15, 0x772850addddb95a3
li x16, 0x9d4936f8b83d8c15
li x17, 0x98d6bafa5c822479
li x18, 0x19bbc3b0f27ba3ce
li x19, 0x2047385d1e776eab
li x20, 0x316acff821c766db
li x8, 0xd91e30b116bb63a6
fmv.d.x f13, x8
li x8, 0x4f1c6f1943bfe8e3
fmv.d.x f14, x8
li x8, 0x8c36378e3ffd516a
fmv.d.x f15, x8
li x8, 0x81d463bdb44a2999
fmv.d.x f16, x8
li x8, 0xeeb02346a094ff79
fmv.d.x f17, x8
li x8, 0xb1b6c2e9733554e8
fmv.d.x f18, x8
li x8, 0x5d6f772f5e6e5259
fmv.d.x f19, x8
li x8, 0x214e022d2b82bd53
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd9e6cb12f72a8342
sd x10, 0(x9)
li x10, 0xe8e8a072c6e71d2a
sd x10, 8(x9)
li x10, 0xaf6a2e98902e76f8
sd x10, 16(x9)
li x10, 0xbe74e8980ca49add
sd x10, 24(x9)
li x10, 0x6c19bc3efcd7701e
sd x10, 32(x9)
li x10, 0xd00c8085734483c8
sd x10, 40(x9)
li x10, 0x5ef5c8c1fa0699dc
sd x10, 48(x9)
li x10, 0x398be84f836533ad
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffff9a
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x1e
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffc1
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffad
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x65
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x39
sb x9, 0(x8)
li x8, 0xd91e30b116bb63a6
fmv.d.x f13, x8
li x8, 0xfffffffffa3593d7
fmv.d.x f14, x8
li x8, 0xffffffffe50dd9d6
fmv.d.x f15, x8
li x8, 0x81d463bdb44a2999
fmv.d.x f16, x8
li x8, 0xeeb02346a094ff79
fmv.d.x f17, x8
li x8, 0xb1b6c2e9733554e8
fmv.d.x f18, x8
li x8, 0x5d6f772f5e6e5259
fmv.d.x f19, x8
li x8, 0xffffffff7fc00000
fmv.d.x f20, x8
li x8, 0xfa3593d7
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0x1
li x14, 0x0
li x15, 0x772850addddb95a3
li x16, 0x0
li x17, 0xffffffffa094ff79
li x18, 0x0
li x19, 0x2047385d1e776eab
li x20, 0x0
fdiv.s f13, f15, f14, rup # Post data-sensitive cleanup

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
