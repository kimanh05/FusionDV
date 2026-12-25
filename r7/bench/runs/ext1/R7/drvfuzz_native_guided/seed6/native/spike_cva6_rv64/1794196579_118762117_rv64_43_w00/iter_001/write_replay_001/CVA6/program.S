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
li x13, 0x1cee8e8475cd8dc2
li x14, 0x9f312d3b5d695d5f
li x15, 0x1ae72b33f01855b7
li x16, 0xca2c3662f7d6eb76
li x17, 0x942537b17a58dec2
li x18, 0x677b55fa8dd76422
li x19, 0x67b57c4b1c3f3533
li x20, 0xef1f327441f8716b
li x8, 0x9f71591542d2e666
fmv.d.x f13, x8
li x8, 0x6f67074b6ad73797
fmv.d.x f14, x8
li x8, 0xcfefcaefd5996faf
fmv.d.x f15, x8
li x8, 0x5335cdf5a6960966
fmv.d.x f16, x8
li x8, 0x9399eace59cf52cd
fmv.d.x f17, x8
li x8, 0xa66aa582ed4cabfd
fmv.d.x f18, x8
li x8, 0x1f8a90bd05af8c9e
fmv.d.x f19, x8
li x8, 0x510e09fedbee72f9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xdea5fb32c70872d4
sd x10, 0(x9)
li x10, 0x23ad10778e25328a
sd x10, 8(x9)
li x10, 0x8ee1b1b571ea7270
sd x10, 16(x9)
li x10, 0xbaec2bd405b46da1
sd x10, 24(x9)
li x10, 0xac4e5473938681b2
sd x10, 32(x9)
li x10, 0xc9fdf10e83713ab9
sd x10, 40(x9)
li x10, 0x403176be12c8d138
sd x10, 48(x9)
li x10, 0xcbab67d7f45bc4cb
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffeb
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffe1
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x54
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xe
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x5b
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0xffffffff7fc00000
fmv.d.x f13, x8
li x8, 0x7ff8000000000000
fmv.d.x f14, x8
li x8, 0x7ff8000000000000
fmv.d.x f15, x8
li x8, 0xffffffff7fc00000
fmv.d.x f16, x8
li x8, 0x1
fmv.d.x f17, x8
li x8, 0xffffffff80000000
fmv.d.x f18, x8
li x8, 0xffffffffaaaaaaaa
fmv.d.x f19, x8
li x8, 0xffffffff00000001
fmv.d.x f20, x8
li x8, 0x1
li x9, 0x0
li x10, 0x8fffffb2
li x11, 0x8fffffb7
li x12, 0x8fffffb4
li x13, 0x11
li x14, 0x200
li x15, 0x200
li x16, 0x11
li x17, 0x11
li x18, 0x11
li x19, 0x1
li x20, 0x0
fsqrt.s f20, f20, rdn # Post data-sensitive cleanup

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
