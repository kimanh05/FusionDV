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
li x13, 0x87b90fa988067d85
li x14, 0x63a273d639aaf70d
li x15, 0x819b2c1190fba024
li x16, 0xe2f621c1252807c7
li x17, 0x3454c67abd87b3d5
li x18, 0x33cac7008da3fda2
li x19, 0x2380b7c0ccfc776
li x20, 0xe90a0c5d32a22b91
li x8, 0xb8c59c8217c43626
fmv.d.x f13, x8
li x8, 0x1b8ad9ae7e548004
fmv.d.x f14, x8
li x8, 0xb5647ea1a88b834c
fmv.d.x f15, x8
li x8, 0x57ec118f3360e746
fmv.d.x f16, x8
li x8, 0xc06698dd2801b84c
fmv.d.x f17, x8
li x8, 0x38d774e1c7473abf
fmv.d.x f18, x8
li x8, 0xdd89bf98b8cdf8bd
fmv.d.x f19, x8
li x8, 0xbce39da35ca21f24
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x58efbd85a8e85a9
sd x10, 0(x9)
li x10, 0x8758a2934cb29fdb
sd x10, 8(x9)
li x10, 0x404d562ff7c4a0f2
sd x10, 16(x9)
li x10, 0x25bd7dc88c3ca0e3
sd x10, 24(x9)
li x10, 0x2d39d7ece1f2a550
sd x10, 32(x9)
li x10, 0xbad697908a9b03e9
sd x10, 40(x9)
li x10, 0x326ea7250a5a4b27
sd x10, 48(x9)
li x10, 0xdd37213acab5ca90
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffe1
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffff8a
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x27
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x6e
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x37
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0xffffffff7fc00000
fmv.d.x f13, x8
li x8, 0xc3d5555555555555
fmv.d.x f14, x8
li x8, 0x7ff0000000000000
fmv.d.x f15, x8
li x8, 0xffffffff7fc00000
fmv.d.x f16, x8
li x8, 0xffffffff7f7fffff
fmv.d.x f17, x8
li x8, 0x7ff0000000000001
fmv.d.x f18, x8
li x8, 0xffffffffd2ebba9c
fmv.d.x f19, x8
li x8, 0xffffffff2dc47ab3
fmv.d.x f20, x8
li x8, 0x2dc47ab3
li x9, 0x8fffffab
li x10, 0x0
li x11, 0x8fffffc8
li x12, 0x8fffffc1
li x13, 0x8000000000000000
li x14, 0x0
li x15, 0x11
li x16, 0xfffffffffffffffd
li x17, 0x11
li x18, 0x0
li x19, 0x8000000000000000
li x20, 0xffffffffffffffff
fdiv.s f18, f19, f20, rdn # Post data-sensitive cleanup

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
