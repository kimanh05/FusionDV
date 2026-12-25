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
li x13, 0xa300a7f745de15b7
li x14, 0x3568933aebb6401d
li x15, 0x8257b4a9f9e4a0b3
li x16, 0xfdcadd5556da3514
li x17, 0xe3fca38b1daafbac
li x18, 0x2857ba7ddedd701f
li x19, 0xc85703b55670eec3
li x20, 0x9e54313ba05a7505
li x8, 0x3973fede4ad62abc
fmv.d.x f13, x8
li x8, 0x645bb88d3aed3ce
fmv.d.x f14, x8
li x8, 0x2965ff99d9c291e4
fmv.d.x f15, x8
li x8, 0xff826c7edb8f8461
fmv.d.x f16, x8
li x8, 0xc2e549993e413abb
fmv.d.x f17, x8
li x8, 0x7a87ab168d77bc73
fmv.d.x f18, x8
li x8, 0xbed0240d0e7b9aab
fmv.d.x f19, x8
li x8, 0x47954f98d3acae1e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb16b60d6cffb1bbc
sd x10, 0(x9)
li x10, 0xf0f20a782e33e422
sd x10, 8(x9)
li x10, 0x52f232f49911761c
sd x10, 16(x9)
li x10, 0x472bcd042e306278
sd x10, 24(x9)
li x10, 0xd3dce955ed1b2004
sd x10, 32(x9)
li x10, 0x165e49d90a68d2ec
sd x10, 40(x9)
li x10, 0xb96a2664da0971e1
sd x10, 48(x9)
li x10, 0x670bd173a2842988
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffe1
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x9
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x26
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x29
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x67
sb x9, 0(x8)
li x8, 0x7ff8000000000000
fmv.d.x f13, x8
li x8, 0xffffffff00000001
fmv.d.x f14, x8
li x8, 0xffffffff7fc00000
fmv.d.x f15, x8
li x8, 0xc3d5555555555555
fmv.d.x f16, x8
li x8, 0xc2e549993e413abb
fmv.d.x f17, x8
li x8, 0xffffffff7fc00000
fmv.d.x f18, x8
li x8, 0x7ff0000000000001
fmv.d.x f19, x8
li x8, 0xffffffff7fc00000
fmv.d.x f20, x8
li x8, 0x8fffffb5
li x9, 0x8fffffc8
li x10, 0x8fffffb1
li x11, 0x8fffffb4
li x12, 0x8fffffb4
li x13, 0x40000000000
li x14, 0x40000000000
li x15, 0x8000000000000000
li x16, 0x11
li x17, 0x11
li x18, 0x0
li x19, 0x8000000000000000
li x20, 0x11
fdiv.s f19, f16, f16, rmm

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
