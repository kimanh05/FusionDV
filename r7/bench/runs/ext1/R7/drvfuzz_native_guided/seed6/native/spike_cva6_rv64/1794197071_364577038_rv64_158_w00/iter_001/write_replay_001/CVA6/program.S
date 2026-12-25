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
li x13, 0x617262009d03c05
li x14, 0x9dc0b8d9340d615f
li x15, 0x88f99f3fd1d00186
li x16, 0x7c57417c492d1804
li x17, 0xe36640872bf12f22
li x18, 0xfaa86b5d3e687973
li x19, 0xc69556ee5b1bc4b0
li x20, 0xd2660a1a2e274ff6
li x8, 0xda9f66aa71ede49a
fmv.d.x f13, x8
li x8, 0xbd75f8774a16474c
fmv.d.x f14, x8
li x8, 0x3d270d27dce8a21d
fmv.d.x f15, x8
li x8, 0x7177f62d7a8f8fba
fmv.d.x f16, x8
li x8, 0x41cdb19c7b0dc104
fmv.d.x f17, x8
li x8, 0xaa9641ea0204d55e
fmv.d.x f18, x8
li x8, 0xf387c1043b1d22c4
fmv.d.x f19, x8
li x8, 0x14aecc9d10038fa3
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3e872f8cf9b03e05
sd x10, 0(x9)
li x10, 0xb93aed79ff3d2371
sd x10, 8(x9)
li x10, 0xb5368a51f0642482
sd x10, 16(x9)
li x10, 0xc5991e88b95df9d0
sd x10, 24(x9)
li x10, 0x9ad3466bef16a6a1
sd x10, 32(x9)
li x10, 0x49d141412ac0be62
sd x10, 40(x9)
li x10, 0xce6cefb14c351cae
sd x10, 48(x9)
li x10, 0x3d7f3cc881e3b5af
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x23
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffff8a
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x36
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x1e
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffff9a
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffae
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x7ff0000000000001
fmv.d.x f13, x8
li x8, 0x4031000000000000
fmv.d.x f14, x8
li x8, 0x3e87f3a7944535f5
fmv.d.x f15, x8
li x8, 0x97c5b58bc4a9108e
fmv.d.x f16, x8
li x8, 0x7ff8000000000000
fmv.d.x f17, x8
li x8, 0x0
fmv.d.x f18, x8
li x8, 0xffffffff807fffff
fmv.d.x f19, x8
li x8, 0xffffffff007fffff
fmv.d.x f20, x8
li x8, 0x7ff8000000000000
li x9, 0x0
li x10, 0x8fffffc7
li x11, 0x8fffffbf
li x12, 0x0
li x13, 0xfffffffffffffffe
li x14, 0x0
li x15, 0x3e872f8cf9b03e04
li x16, 0x11
li x17, 0x0
li x18, 0x11
li x19, 0x0
li x20, 0x11
fdiv.s f14, f16, f16, rup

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
