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
li x13, 0xd2ffc579d367c05e
li x14, 0x21adf51c22c5341f
li x15, 0x99a21d8a2b20ef6
li x16, 0xe093f2bc687d6b4e
li x17, 0x8b4c3ac39a450096
li x18, 0xb914ccafb85925cf
li x19, 0xe54d4be54d46dfa2
li x20, 0xf88914c145df99a7
li x8, 0xa4a5c0bfd1990468
fmv.d.x f13, x8
li x8, 0x2001d6e091010d8
fmv.d.x f14, x8
li x8, 0xa5886909a55c142e
fmv.d.x f15, x8
li x8, 0xb2d3686ef9e11ba1
fmv.d.x f16, x8
li x8, 0xa9d91750a94b7b7f
fmv.d.x f17, x8
li x8, 0xdf36341c1feade2b
fmv.d.x f18, x8
li x8, 0x10c32c6bb9da5db1
fmv.d.x f19, x8
li x8, 0x5d937b6b1a1d0304
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x85659d9bdf9133fd
sd x10, 0(x9)
li x10, 0x3b8c7e437d2e6179
sd x10, 8(x9)
li x10, 0x41c9455a51d36fc3
sd x10, 16(x9)
li x10, 0x4b8914cda86e0271
sd x10, 24(x9)
li x10, 0x83497d88e420d518
sd x10, 32(x9)
li x10, 0xefed1b457f5773fb
sd x10, 40(x9)
li x10, 0x5342f42629d3fdce
sd x10, 48(x9)
li x10, 0xc042aa14b1767aec
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x65
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x6e
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffa8
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x14
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x57
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x29
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x26
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x14
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0xffffffff7f800001
fmv.d.x f13, x8
li x8, 0xffffffff807fffff
fmv.d.x f14, x8
li x8, 0xffffffff00000001
fmv.d.x f15, x8
li x8, 0x7ff0000000000001
fmv.d.x f16, x8
li x8, 0xffffffff7fc00000
fmv.d.x f17, x8
li x8, 0x7ff8000000000000
fmv.d.x f18, x8
li x8, 0x7ff8000000000000
fmv.d.x f19, x8
li x8, 0x43f0000000000000
fmv.d.x f20, x8
li x8, 0x7f800001
li x9, 0x8fffffc0
li x10, 0x8fffffb4
li x11, 0x0
li x12, 0x8fffffc5
li x13, 0xffffffffffffffff
li x14, 0x11
li x15, 0x0
li x16, 0x11
li x17, 0x11
li x18, 0x11
li x19, 0x11
li x20, 0x0
csrrs x17, fflags, x0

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
