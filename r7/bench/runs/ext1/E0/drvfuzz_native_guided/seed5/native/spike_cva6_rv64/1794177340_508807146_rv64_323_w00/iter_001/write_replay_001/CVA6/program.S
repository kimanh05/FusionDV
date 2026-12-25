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
li x13, 0x38a47f6bbe151f23
li x14, 0x3e0dd392949064b9
li x15, 0x9d9fc5aa3740b5c3
li x16, 0x83a571532347e79f
li x17, 0x9968b40249c703d5
li x18, 0x6d4bddf1f0379022
li x19, 0x7d5dd81281a1b34
li x20, 0x185183380c4edb52
li x8, 0x5df73dd922dae8cf
fmv.d.x f13, x8
li x8, 0x1082378a7159ed64
fmv.d.x f14, x8
li x8, 0xcd0ae2348376e3d4
fmv.d.x f15, x8
li x8, 0x188027a18c0d530f
fmv.d.x f16, x8
li x8, 0xdf57307a43249151
fmv.d.x f17, x8
li x8, 0x16caad329551c60e
fmv.d.x f18, x8
li x8, 0x66fb5cc2fdf74a4f
fmv.d.x f19, x8
li x8, 0xefbd75c4a2fa9032
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe61479028b0f8a28
sd x10, 0(x9)
li x10, 0x9970d5983b454e5c
sd x10, 8(x9)
li x10, 0xe9e67e52d3606770
sd x10, 16(x9)
li x10, 0xd1e134b66eed3c09
sd x10, 24(x9)
li x10, 0xa0448c24017002c0
sd x10, 32(x9)
li x10, 0xe76d966da9385997
sd x10, 40(x9)
li x10, 0x450e766d35cee74c
sd x10, 48(x9)
li x10, 0x73464cda6920fba5
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffff8a
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xf
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x14
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x9
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x6e
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffe1
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xe
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x73
sb x9, 0(x8)
li x8, 0xffffffff08ad9da7
fmv.d.x f13, x8
li x8, 0xffffffff00000000
fmv.d.x f14, x8
li x8, 0xec737b4fc41331cf
fmv.d.x f15, x8
li x8, 0xffffffff7fc00000
fmv.d.x f16, x8
li x8, 0x1
fmv.d.x f17, x8
li x8, 0xffffffff231080d2
fmv.d.x f18, x8
li x8, 0xfffffffffffff
fmv.d.x f19, x8
li x8, 0xffffffff80000000
fmv.d.x f20, x8
li x8, 0x0
li x9, 0x0
li x10, 0x8fffffa9
li x11, 0x0
li x12, 0x0
li x13, 0x7ffffffffffffcdc
li x14, 0x0
li x15, 0xffffffffffffffff
li x16, 0x8000000000000000
li x17, 0x11
li x18, 0xffffffffffffffff
li x19, 0x8000000000000000
li x20, 0x11
fdiv.s f15, f17, f15, rmm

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
