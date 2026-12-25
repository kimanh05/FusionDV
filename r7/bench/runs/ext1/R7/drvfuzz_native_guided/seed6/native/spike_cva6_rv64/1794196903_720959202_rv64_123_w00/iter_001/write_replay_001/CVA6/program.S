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
li x13, 0x2878499fb7ea405b
li x14, 0x277357b8bfad2db9
li x15, 0x8d697f66ecf09b58
li x16, 0xfdbe840efe232006
li x17, 0x96fc1c629a9e1aa8
li x18, 0x7a097a5d33747e8f
li x19, 0x7f027c9964e95320
li x20, 0x76e6bb5b53c9ba2d
li x8, 0xf2f77b1d13f6a74a
fmv.d.x f13, x8
li x8, 0x9f24e137991853dd
fmv.d.x f14, x8
li x8, 0x9be780ea840f2bb5
fmv.d.x f15, x8
li x8, 0xe7acb9d7dff7a4b2
fmv.d.x f16, x8
li x8, 0x9a3c69a3babfe5a9
fmv.d.x f17, x8
li x8, 0x2cae8e1399c3f51c
fmv.d.x f18, x8
li x8, 0xe8f14d1c64a69e57
fmv.d.x f19, x8
li x8, 0xc58f7af40e7c8b1a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2ae31c0a6956f451
sd x10, 0(x9)
li x10, 0x60613a90a0ba63f8
sd x10, 8(x9)
li x10, 0xa8f0895e95257c02
sd x10, 16(x9)
li x10, 0x9a6e9fcb874f9c14
sd x10, 24(x9)
li x10, 0xb93027fbaf868fa
sd x10, 32(x9)
li x10, 0x18db3fe928e4c4d3
sd x10, 40(x9)
li x10, 0xc7c85e8811e3b81e
sd x10, 48(x9)
li x10, 0x91693eabd607acba
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffa8
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x14
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x6e
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffff9a
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x1e
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8000000000000000
fmv.d.x f13, x8
li x8, 0x7ff8000000000000
fmv.d.x f14, x8
li x8, 0xffffffff7fc00000
fmv.d.x f15, x8
li x8, 0xe8f14d1d4a755d56
fmv.d.x f16, x8
li x8, 0x8000000000000000
fmv.d.x f17, x8
li x8, 0x2cae8e1399c3f51c
fmv.d.x f18, x8
li x8, 0xffffffff5f7fffff
fmv.d.x f19, x8
li x8, 0x7ff0000000000001
fmv.d.x f20, x8
li x8, 0x7f800001
li x9, 0x0
li x10, 0x0
li x11, 0x8fffffd8
li x12, 0x8fffffc9
li x13, 0x5555555555555555
li x14, 0x11
li x15, 0x7fffffffffffffff
li x16, 0x11
li x17, 0x11
li x18, 0xffffffffffffffff
li x19, 0x505050505050505
li x20, 0x0
fdiv.s f20, f16, f13, dyn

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
