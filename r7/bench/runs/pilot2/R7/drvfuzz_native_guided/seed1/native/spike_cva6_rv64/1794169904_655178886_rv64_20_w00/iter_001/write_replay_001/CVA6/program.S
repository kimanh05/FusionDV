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
li x13, 0x5f425ca08074236a
li x14, 0x544649249afd3f7c
li x15, 0xd6ab5ad8a28253bc
li x16, 0x9519fc380eac2e7f
li x17, 0x726511ab21722c09
li x18, 0x71529fa7e106e2ad
li x19, 0x556db997f31ece30
li x20, 0xeeb1431af5261465
li x8, 0x3ca2fef4db5a1bfb
fmv.d.x f13, x8
li x8, 0x895f951edbf3da73
fmv.d.x f14, x8
li x8, 0xafeae2fe62de351c
fmv.d.x f15, x8
li x8, 0xd9832bd5da402217
fmv.d.x f16, x8
li x8, 0xcb042c82b6ddbf3e
fmv.d.x f17, x8
li x8, 0xf6d01f178ad74a8c
fmv.d.x f18, x8
li x8, 0xdd5fdc64af5dc376
fmv.d.x f19, x8
li x8, 0xb9fda78f77fdb718
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe3c4b7d819c045dd
sd x10, 0(x9)
li x10, 0x9bdeaac5be9fbe31
sd x10, 8(x9)
li x10, 0x800ec10e2954df1f
sd x10, 16(x9)
li x10, 0x78314920d248b2d0
sd x10, 24(x9)
li x10, 0x3805696d5256bd54
sd x10, 32(x9)
li x10, 0xa19727990df0a7c9
sd x10, 40(x9)
li x10, 0x87ba564483c433d1
sd x10, 48(x9)
li x10, 0xbaaa710d99ed0d1e
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffb7
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x1f
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x54
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x29
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xe
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffc1
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xe
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x54
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x27
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x1e
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x7ff8000000000000
fmv.d.x f13, x8
li x8, 0x0
fmv.d.x f14, x8
li x8, 0xffffffff7fc00000
fmv.d.x f15, x8
li x8, 0xffffffff00800000
fmv.d.x f16, x8
li x8, 0x7ff0000000000001
fmv.d.x f17, x8
li x8, 0x8000000000000000
fmv.d.x f18, x8
li x8, 0x8000000000000000
fmv.d.x f19, x8
li x8, 0xffffffff007fffff
fmv.d.x f20, x8
li x8, 0x7ff0000000000001
li x9, 0x0
li x10, 0x0
li x11, 0x8fffffaf
li x12, 0x0
li x13, 0x2
li x14, 0x15
li x15, 0x15
li x16, 0x8000000000000000
li x17, 0x15
li x18, 0x80000000000002e6
li x19, 0x15
li x20, 0x7ff0000000000001
csrrs x19, fflags, x0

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
