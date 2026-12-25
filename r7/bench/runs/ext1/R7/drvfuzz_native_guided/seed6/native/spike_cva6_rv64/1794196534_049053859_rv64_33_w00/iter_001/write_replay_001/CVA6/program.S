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
li x13, 0x56e7020dc4c19907
li x14, 0x2700e4c9ad66e724
li x15, 0xf01a43ea0adb0fc8
li x16, 0x60d3e0a53256d6db
li x17, 0xf1faa3e4b81dc2a6
li x18, 0x819074ada42fb416
li x19, 0xe092b3d5f24d998
li x20, 0xcaedcf763d02e1ed
li x8, 0x35ad62a924dcb73c
fmv.d.x f13, x8
li x8, 0xd84f73086f9c612e
fmv.d.x f14, x8
li x8, 0xce3cbefaf1dbe528
fmv.d.x f15, x8
li x8, 0x6265bb1e1ee76ca2
fmv.d.x f16, x8
li x8, 0x5925471c4dbc8084
fmv.d.x f17, x8
li x8, 0xdd95300fb691954d
fmv.d.x f18, x8
li x8, 0xb2daa9e45091d3a8
fmv.d.x f19, x8
li x8, 0xba0d374a40464dfd
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2d8db6a7c425a520
sd x10, 0(x9)
li x10, 0xf129038bbd58190a
sd x10, 8(x9)
li x10, 0xd39eb75e58eebe76
sd x10, 16(x9)
li x10, 0x9cc70543cf6dffb3
sd x10, 24(x9)
li x10, 0x72f87c4086207003
sd x10, 32(x9)
li x10, 0xb15658962c9cf4ec
sd x10, 40(x9)
li x10, 0x7846d4a0e973c766
sd x10, 48(x9)
li x10, 0x2e64fbb034a11144
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x29
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffb7
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x66
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x2e
sb x9, 0(x8)
li x8, 0xffffffff7fc00000
fmv.d.x f13, x8
li x8, 0x5f1aff0568dce65f
fmv.d.x f14, x8
li x8, 0xce3cbefaf1dbe528
fmv.d.x f15, x8
li x8, 0x43e0000000000000
fmv.d.x f16, x8
li x8, 0x7ff8000000000000
fmv.d.x f17, x8
li x8, 0x5f1aff0568dce65f
fmv.d.x f18, x8
li x8, 0xffffffff7fc00000
fmv.d.x f19, x8
li x8, 0xffffffff4f000000
fmv.d.x f20, x8
li x8, 0x5f1aff0568dce65f
li x9, 0x0
li x10, 0x8fffffaf
li x11, 0x8fffffdc
li x12, 0x8fffffc6
li x13, 0x0
li x14, 0x11
li x15, 0x11
li x16, 0x11
li x17, 0xffffffffffffffff
li x18, 0x11
li x19, 0xa520
li x20, 0x11
fsqrt.d f16, f18, rdn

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
