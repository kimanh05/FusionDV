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
li x13, 0xb72aa9382f46ed5b
li x14, 0x364d902786d803e8
li x15, 0x58ffc744ae607ce
li x16, 0xc6aad55e72b6ca0c
li x17, 0x4b90b6f6ca2e8981
li x18, 0x2aece7347240808f
li x19, 0x7d7285d7b9373c3
li x20, 0x8ca868ee6baa7240
li x8, 0xdc07c7d323c43405
fmv.d.x f13, x8
li x8, 0x9f93149db46eafce
fmv.d.x f14, x8
li x8, 0x501855555116b0a8
fmv.d.x f15, x8
li x8, 0x73ad41fc74e1e655
fmv.d.x f16, x8
li x8, 0x3c53c19f17d198a4
fmv.d.x f17, x8
li x8, 0xa1001fcb777aba08
fmv.d.x f18, x8
li x8, 0xef519d4abdeec62d
fmv.d.x f19, x8
li x8, 0x737093ae3510e587
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x92b58060c1e3ecf2
sd x10, 0(x9)
li x10, 0xa2a72003e7dc1e6d
sd x10, 8(x9)
li x10, 0xbe7637a452a13795
sd x10, 16(x9)
li x10, 0xbb9b8777b7d779fa
sd x10, 24(x9)
li x10, 0x2b469ed6574901d6
sd x10, 32(x9)
li x10, 0x39ccd42db21c71e7
sd x10, 40(x9)
li x10, 0xba1c2a6ac4a1b67d
sd x10, 48(x9)
li x10, 0x933cf15e59804b8c
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffc1
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x1e
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x37
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x37
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffb7
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x57
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0xffffffffb3380461
fmv.d.x f13, x8
li x8, 0x0
fmv.d.x f14, x8
li x8, 0x8000000000000000
fmv.d.x f15, x8
li x8, 0x7ff0000000000001
fmv.d.x f16, x8
li x8, 0x7ff8000000000000
fmv.d.x f17, x8
li x8, 0x8000000000000000
fmv.d.x f18, x8
li x8, 0x0
fmv.d.x f19, x8
li x8, 0xffffffff7fc00000
fmv.d.x f20, x8
li x8, 0x0
li x9, 0x8fffffad
li x10, 0x0
li x11, 0x8fffffb9
li x12, 0x8fffffc3
li x13, 0x13
li x14, 0xaaaaaaaaaaaaaaaa
li x15, 0x13
li x16, 0x13
li x17, 0xaaaaaaaaaaaaaabd
li x18, 0x13
li x19, 0x13
li x20, 0xa4
fsqrt.s f18, f19, rdn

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
