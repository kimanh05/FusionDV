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
li x13, 0x2c9c4f4a3f188f30
li x14, 0x18d5ffe52051ae68
li x15, 0x9bcb3b12c9d30f3
li x16, 0x75836e9a46a9ba3c
li x17, 0x32d0d4e3c7c4c2b6
li x18, 0x7791e61e4e2591f1
li x19, 0x933b495506ee5fcc
li x20, 0x147224e38dd445e8
li x8, 0xf37415a9d5e7f669
fmv.d.x f13, x8
li x8, 0x8cf34221ba306a9e
fmv.d.x f14, x8
li x8, 0xc8fcf377d15e75ef
fmv.d.x f15, x8
li x8, 0x317c0532f17bc889
fmv.d.x f16, x8
li x8, 0xa7bc21637e029dcb
fmv.d.x f17, x8
li x8, 0xd7fd553ced7b70e4
fmv.d.x f18, x8
li x8, 0xa0bf4b1e711bf82e
fmv.d.x f19, x8
li x8, 0x1f0adcc4c7c2e92c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xfacc08e4a4cf48f
sd x10, 0(x9)
li x10, 0x13fa8ba6019e25d5
sd x10, 8(x9)
li x10, 0x1073e6f966b1fac2
sd x10, 16(x9)
li x10, 0xd0b849eef1793c91
sd x10, 24(x9)
li x10, 0x28b3763a3edf20e5
sd x10, 32(x9)
li x10, 0x8ac49e96636074ab
sd x10, 40(x9)
li x10, 0x80d9b9a118bc5cfb
sd x10, 48(x9)
li x10, 0xfc4c7567676c862c
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x66
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffff8a
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x95f655013e067b7e
fmv.d.x f13, x8
li x8, 0x7ff0000000000001
fmv.d.x f14, x8
li x8, 0xffffffff5eaaaaaa
fmv.d.x f15, x8
li x8, 0xbff0000000000000
fmv.d.x f16, x8
li x8, 0xffffffff00000000
fmv.d.x f17, x8
li x8, 0xfffffffffe7c4780
fmv.d.x f18, x8
li x8, 0xffffffff8b187e29
fmv.d.x f19, x8
li x8, 0x7ff0000000000001
fmv.d.x f20, x8
li x8, 0xfe7c4780
li x9, 0x8fffffb9
li x10, 0x8fffffb8
li x11, 0x8fffffb5
li x12, 0x0
li x13, 0x1f
li x14, 0x1f
li x15, 0xffffffffffffffff
li x16, 0xaaaaaaaaaaaaaaaa
li x17, 0xaaaaaaaaaaaaaaaa
li x18, 0x0
li x19, 0x7
li x20, 0x0
fdiv.s f17, f19, f18, rup # Post data-sensitive cleanup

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
