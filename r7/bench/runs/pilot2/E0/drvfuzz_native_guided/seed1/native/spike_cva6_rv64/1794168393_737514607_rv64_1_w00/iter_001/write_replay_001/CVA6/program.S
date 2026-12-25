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
li x13, 0xa13967cce903d01a
li x14, 0xfbbd77e9f53ac102
li x15, 0xaf5b6e45dd68c082
li x16, 0x5cc834e3fd2cdaab
li x17, 0xbeaa31ae7542bc2c
li x18, 0xe4336f7364b307b
li x19, 0xef3014bfc567135e
li x20, 0xe0702ce24eb8b34
li x8, 0x2622cbe189145f6b
fmv.d.x f13, x8
li x8, 0x93874fc67c06250d
fmv.d.x f14, x8
li x8, 0xea027d9b70afc148
fmv.d.x f15, x8
li x8, 0xb1912450c7d0672
fmv.d.x f16, x8
li x8, 0x512bc2e355844b51
fmv.d.x f17, x8
li x8, 0xa0c72ec033d212be
fmv.d.x f18, x8
li x8, 0x8d4528e7fd9c40a5
fmv.d.x f19, x8
li x8, 0xe78115e8542112ed
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x9d814c56e92a432b
sd x10, 0(x9)
li x10, 0x5fc659a9cae48e57
sd x10, 8(x9)
li x10, 0xfdb4f2bb79b2d5a8
sd x10, 16(x9)
li x10, 0xa431fa43613363fe
sd x10, 24(x9)
li x10, 0xc32ec435c2ccaae6
sd x10, 32(x9)
li x10, 0xfe602e3c56167bbb
sd x10, 40(x9)
li x10, 0x478c7f4efe9508b
sd x10, 48(x9)
li x10, 0x76507072f8be561f
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x57
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x5f
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffa8
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x1f
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x76
sb x9, 0(x8)
li x8, 0xffffffff7fc00000
fmv.d.x f13, x8
li x8, 0xffffffff7f800001
fmv.d.x f14, x8
li x8, 0x6477f9d0a29743de
fmv.d.x f15, x8
li x8, 0x797a714b4bcb3645
fmv.d.x f16, x8
li x8, 0x2aed03cd757373b9
fmv.d.x f17, x8
li x8, 0xa0c72ec033d212be
fmv.d.x f18, x8
li x8, 0xffffffff5f000000
fmv.d.x f19, x8
li x8, 0x7ff0000000000000
fmv.d.x f20, x8
li x8, 0x7f800001
li x9, 0x8fffffae
li x10, 0x8fffffab
li x11, 0x0
li x12, 0x8fffffb8
li x13, 0x11
li x14, 0xffffffffffffffff
li x15, 0x0
li x16, 0x11
li x17, 0x11
li x18, 0x11
li x19, 0x0
li x20, 0xffffffffffffffef
fdiv.s f16, f17, f16, dyn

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
