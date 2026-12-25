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
li x13, 0x31ca8a1d4b828a7b
li x14, 0xb0df3452a974cf17
li x15, 0xee2afa166421824d
li x16, 0x1ea9a297c9e1c669
li x17, 0x5a8873177010592d
li x18, 0xea9a13e929532db7
li x19, 0xc4586698772fec8a
li x20, 0x7f5f9dcb10ab027c
li x8, 0x22803988863fc5f1
fmv.d.x f13, x8
li x8, 0x87fe20752d60dc75
fmv.d.x f14, x8
li x8, 0x8de2afa38d5e000a
fmv.d.x f15, x8
li x8, 0xc66f6d30fb1b01b7
fmv.d.x f16, x8
li x8, 0x7c37b4036db48d1e
fmv.d.x f17, x8
li x8, 0xd316b1ecb5267eba
fmv.d.x f18, x8
li x8, 0x9d8a69f0f00b000
fmv.d.x f19, x8
li x8, 0x9ab8b5bf650ce65c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xdf487a5e14944d
sd x10, 0(x9)
li x10, 0x184a929976f883f6
sd x10, 8(x9)
li x10, 0x1491761d6dd740bb
sd x10, 16(x9)
li x10, 0x88f247fb2677d2e7
sd x10, 24(x9)
li x10, 0x8bebca177936226
sd x10, 32(x9)
li x10, 0x3b16701da053af39
sd x10, 40(x9)
li x10, 0x144628b27e513fdc
sd x10, 48(x9)
li x10, 0x46d2001976ef1fb9
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x14
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x14
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x26
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x26
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x14
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x1f
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x46
sb x9, 0(x8)
li x8, 0xffffffff13d10ef1
fmv.d.x f13, x8
li x8, 0xffffffffceb4fad5
fmv.d.x f14, x8
li x8, 0xffffffff9fafee46
fmv.d.x f15, x8
li x8, 0xffffffff7fc00000
fmv.d.x f16, x8
li x8, 0xffffffff80000000
fmv.d.x f17, x8
li x8, 0x41dfffffffc00000
fmv.d.x f18, x8
li x8, 0xffffffffcd883469
fmv.d.x f19, x8
li x8, 0x7ff8000000000000
fmv.d.x f20, x8
li x8, 0xceb4fad5
li x9, 0x8fffffd8
li x10, 0x0
li x11, 0x0
li x12, 0x8fffffae
li x13, 0xffffffffffffffff
li x14, 0x11
li x15, 0xbac8a725bd99c26e
li x16, 0x10
li x17, 0x8000000000000000
li x18, 0x10
li x19, 0x5555555555555555
li x20, 0x11
fdiv.s f17, f19, f14, dyn # Post data-sensitive cleanup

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
