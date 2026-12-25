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
li x13, 0x4d29aeb036e61713
li x14, 0x5d21590f6084f56b
li x15, 0x557195992cd664be
li x16, 0x94c04af91076b3ef
li x17, 0x204952856943acef
li x18, 0xce4d26fcdae17fc
li x19, 0x2b006117ec282e62
li x20, 0xd77a11ba0685d0ad
li x8, 0x686136236a4183b3
fmv.d.x f13, x8
li x8, 0x300a7131d6123891
fmv.d.x f14, x8
li x8, 0xeb934bb046d1cdcd
fmv.d.x f15, x8
li x8, 0x7e47e3afedd65961
fmv.d.x f16, x8
li x8, 0x133f1de071015bab
fmv.d.x f17, x8
li x8, 0x80b7f8d0a9d51573
fmv.d.x f18, x8
li x8, 0xcd1ba2dc4ae8c52
fmv.d.x f19, x8
li x8, 0x9e09a5ea7e612976
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2d77aef4b2055518
sd x10, 0(x9)
li x10, 0xcdec67f1c51906fe
sd x10, 8(x9)
li x10, 0xf113dc21ea5f86c4
sd x10, 16(x9)
li x10, 0xbaf9249d24214fc7
sd x10, 24(x9)
li x10, 0xdbb47fe93d6373b9
sd x10, 32(x9)
li x10, 0xa4d3f82fe52cb030
sd x10, 40(x9)
li x10, 0x98e04118be5e8368
sd x10, 48(x9)
li x10, 0x801adb8bb555ef3b
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffae
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x5f
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0xffffffff00000001
fmv.d.x f13, x8
li x8, 0xe7ef7862103d1ade
fmv.d.x f14, x8
li x8, 0x1e60000000000000
fmv.d.x f15, x8
li x8, 0xffffffff7f800001
fmv.d.x f16, x8
li x8, 0x7ff8000000000000
fmv.d.x f17, x8
li x8, 0xffffffff007fffff
fmv.d.x f18, x8
li x8, 0x7ff8000000000000
fmv.d.x f19, x8
li x8, 0xce7f07efb8837ba0
fmv.d.x f20, x8
li x8, 0xe7ef7862103d1ade
li x9, 0x0
li x10, 0x8fffffd8
li x11, 0x8fffffd6
li x12, 0x8fffffde
li x13, 0x0
li x14, 0xc
li x15, 0xaaaaaaaaaaaaaaaa
li x16, 0x73b9
li x17, 0x1f
li x18, 0x5555555555555000
li x19, 0xffffffffffffff9d
li x20, 0x1f
fdiv.d f14, f20, f14, dyn # Post data-sensitive cleanup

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
