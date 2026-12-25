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
li x13, 0x58ce1e698c2eab51
li x14, 0x3fc954f911340483
li x15, 0x911e8fae588fb7a7
li x16, 0xfc10acb92a5d8c5a
li x17, 0x2e0ad24be0ff8dbe
li x18, 0x6992e383242ecd8d
li x19, 0x9f6f6e716ccc24ec
li x20, 0x26fb852b181f8a45
li x8, 0xf227346475893780
fmv.d.x f13, x8
li x8, 0x33d052b93cdb5a55
fmv.d.x f14, x8
li x8, 0xb4790fb46adf979f
fmv.d.x f15, x8
li x8, 0xc89adf7196446a34
fmv.d.x f16, x8
li x8, 0xfdb0973f051a7110
fmv.d.x f17, x8
li x8, 0x9c73d716a7a9740b
fmv.d.x f18, x8
li x8, 0xcacd681bf6467e52
fmv.d.x f19, x8
li x8, 0xefbdb768f098bf2b
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xbb3df9430720bc9f
sd x10, 0(x9)
li x10, 0x21764796ce1d95a3
sd x10, 8(x9)
li x10, 0xe2f4cc13b535472
sd x10, 16(x9)
li x10, 0xc9af9f37d17457f8
sd x10, 24(x9)
li x10, 0xbb04be5cf85f52a
sd x10, 32(x9)
li x10, 0x89b62ae292167347
sd x10, 40(x9)
li x10, 0x55812ec6843da1c5
sd x10, 48(x9)
li x10, 0x4fa6150050933b41
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffa3
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x54
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffc1
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xe
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x57
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x37
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x4f
sb x9, 0(x8)
li x8, 0xffffffff7fc00000
fmv.d.x f13, x8
li x8, 0xfffffffffffff
fmv.d.x f14, x8
li x8, 0x1
fmv.d.x f15, x8
li x8, 0xc89adf7196446a34
fmv.d.x f16, x8
li x8, 0xbbf4d342b515da4e
fmv.d.x f17, x8
li x8, 0x89216a3bc2dc71b1
fmv.d.x f18, x8
li x8, 0xcacd681bf6467e52
fmv.d.x f19, x8
li x8, 0x7ff8000000000000
fmv.d.x f20, x8
li x8, 0x89216a3bc2dc71b1
li x9, 0x0
li x10, 0x8fffffad
li x11, 0x0
li x12, 0x0
li x13, 0x3
li x14, 0x0
li x15, 0x0
li x16, 0x7fffffffffffffff
li x17, 0x13
li x18, 0x200
li x19, 0x13
li x20, 0x13
fdiv.d f13, f17, f18, rdn # Post data-sensitive cleanup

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
