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
li x13, 0x22e483712e3c89e2
li x14, 0x43c55cccdd362ea9
li x15, 0x6607906a35b6daf6
li x16, 0xcedbbbcc5580519b
li x17, 0xd52425784a3607da
li x18, 0xaf348e081183d3bf
li x19, 0xe5340481a683d92
li x20, 0xdbec794065f55a0c
li x8, 0xfe6aefcc33eaddb3
fmv.d.x f13, x8
li x8, 0x796c71444f5d1386
fmv.d.x f14, x8
li x8, 0x411c12620332938b
fmv.d.x f15, x8
li x8, 0x9d19421b7c5b742c
fmv.d.x f16, x8
li x8, 0xc42d982d2c2f2c16
fmv.d.x f17, x8
li x8, 0xba3a0e59ad86b48e
fmv.d.x f18, x8
li x8, 0x193bcc85fa027b6e
fmv.d.x f19, x8
li x8, 0x76ee5468d96f8b4e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x683b82fdbb07edf0
sd x10, 0(x9)
li x10, 0x9d033ff762629272
sd x10, 8(x9)
li x10, 0xc1b4cb029c519d4b
sd x10, 16(x9)
li x10, 0xa4e3f22c75d93ac8
sd x10, 24(x9)
li x10, 0x7362da8b1cd94154
sd x10, 32(x9)
li x10, 0x49e630275864cbd5
sd x10, 40(x9)
li x10, 0xf39978d00f947e59
sd x10, 48(x9)
li x10, 0xfa76fe75621d13bf
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffc1
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x54
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x27
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xf
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffbf
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x7ff0000000000001
fmv.d.x f13, x8
li x8, 0xffffffff7fc00000
fmv.d.x f14, x8
li x8, 0x7ff8000000000000
fmv.d.x f15, x8
li x8, 0xffffffff5eb05372
fmv.d.x f16, x8
li x8, 0x7ff0000000000001
fmv.d.x f17, x8
li x8, 0xffffffff00000000
fmv.d.x f18, x8
li x8, 0x193bcc85fa027b6e
fmv.d.x f19, x8
li x8, 0xffffffff1221bc96
fmv.d.x f20, x8
li x8, 0x7ff0000000000001
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x8fffffc5
li x13, 0x40000000000000
li x14, 0xffffffffffffffff
li x15, 0x100
li x16, 0x13
li x17, 0xffffffffffffffff
li x18, 0x7fffffff
li x19, 0x13
li x20, 0x7fffffffffffffff
fsqrt.s f14, f20, rdn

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
