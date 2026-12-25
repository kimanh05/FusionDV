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
li x13, 0x990475dc6265e067
li x14, 0x50ffca7ce965b953
li x15, 0x81b6ccd48150d1b5
li x16, 0x2181686e1b7f14e
li x17, 0xa081814b97164f4b
li x18, 0xc6a2947f58faabb4
li x19, 0xffcbb813d0d1c7ed
li x20, 0xdeeb52f3e65dae68
li x8, 0x1c83a3a59fdc9ec7
fmv.d.x f13, x8
li x8, 0xe418250b5b745b3c
fmv.d.x f14, x8
li x8, 0x9b38c309d0e5babe
fmv.d.x f15, x8
li x8, 0x56913a9a8c7d420f
fmv.d.x f16, x8
li x8, 0xb947c97da1560d10
fmv.d.x f17, x8
li x8, 0xe754dbde790f74a2
fmv.d.x f18, x8
li x8, 0x9dd296976dc5664b
fmv.d.x f19, x8
li x8, 0xd9fa28d3fa885f17
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xab5aae02fafbd93f
sd x10, 0(x9)
li x10, 0xa432c621e04d7029
sd x10, 8(x9)
li x10, 0x5dca503e524fa6fc
sd x10, 16(x9)
li x10, 0x1aea4a818158d2
sd x10, 24(x9)
li x10, 0x2bc8a935a7b6a957
sd x10, 32(x9)
li x10, 0xbc6c7833f03dbe57
sd x10, 40(x9)
li x10, 0xde80bcdff1f42c3f
sd x10, 48(x9)
li x10, 0x7bca4f2d17a39342
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffae
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x29
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x57
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffa3
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x17
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x7b
sb x9, 0(x8)
li x8, 0xffffffffbf800000
fmv.d.x f13, x8
li x8, 0xffffffff7fc00000
fmv.d.x f14, x8
li x8, 0xfffffffffffff
fmv.d.x f15, x8
li x8, 0x56913a9a8c7d420e
fmv.d.x f16, x8
li x8, 0x7ff0000000000001
fmv.d.x f17, x8
li x8, 0x7ff8000000000000
fmv.d.x f18, x8
li x8, 0x1
fmv.d.x f19, x8
li x8, 0x7ff0000000000001
fmv.d.x f20, x8
li x8, 0x8fffffd0
li x9, 0x8fffffac
li x10, 0x8fffffb9
li x11, 0x8fffffc5
li x12, 0x8fffffca
li x13, 0x11
li x14, 0xffffffff80000000
li x15, 0x11
li x16, 0x11
li x17, 0x8000000000000000
li x18, 0x0
li x19, 0x11
li x20, 0x0
fdiv.s f16, f17, f17, rup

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
