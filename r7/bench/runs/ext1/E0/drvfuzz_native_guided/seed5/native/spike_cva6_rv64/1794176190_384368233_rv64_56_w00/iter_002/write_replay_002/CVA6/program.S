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
li x13, 0x10c2653cd29905bf
li x14, 0x29347ecf00ed2731
li x15, 0x69e3551136b1b2d9
li x16, 0x304a70affd0415
li x17, 0xf88cdd5303af154
li x18, 0xc3a1d9f3669c7e66
li x19, 0xd3720e2e975048fd
li x20, 0x260c723d1bbfc37e
li x8, 0x4fa1e9eb777a5aab
fmv.d.x f13, x8
li x8, 0xce83a3e56be6f870
fmv.d.x f14, x8
li x8, 0xff89bd01dabae589
fmv.d.x f15, x8
li x8, 0x46441d2a1f173e34
fmv.d.x f16, x8
li x8, 0x22b2b32c1d128115
fmv.d.x f17, x8
li x8, 0xb41c8a345892d5b0
fmv.d.x f18, x8
li x8, 0x8464915e898b470c
fmv.d.x f19, x8
li x8, 0x3727fac6fd9e4762
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xca79172e7038fad9
sd x10, 0(x9)
li x10, 0xc222d4cd918bb1fd
sd x10, 8(x9)
li x10, 0x1c92595de5c4abc9
sd x10, 16(x9)
li x10, 0x908ecf909e00bb3b
sd x10, 24(x9)
li x10, 0x8100fce2a579d629
sd x10, 32(x9)
li x10, 0xb5fea0ace4c606e0
sd x10, 40(x9)
li x10, 0x992e1f7f82169984
sd x10, 48(x9)
li x10, 0x516e50ad09e07b81
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x17
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x29
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x1f
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x9
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffad
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x6e
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x51
sb x9, 0(x8)
li x8, 0xffffffffeb259709
fmv.d.x f13, x8
li x8, 0xffffffff7f800000
fmv.d.x f14, x8
li x8, 0xffffffff7fc00000
fmv.d.x f15, x8
li x8, 0x46441d2a1f173e34
fmv.d.x f16, x8
li x8, 0x22b2b32c1d128115
fmv.d.x f17, x8
li x8, 0x4030000000000000
fmv.d.x f18, x8
li x8, 0xffffffffa0e4742f
fmv.d.x f19, x8
li x8, 0x3727fac6fd9e4762
fmv.d.x f20, x8
li x8, 0xa0e4742f
li x9, 0x0
li x10, 0x8fffffb4
li x11, 0x0
li x12, 0x8fffffc4
li x13, 0x7fffffff
li x14, 0x1c0e3eb6
li x15, 0x10
li x16, 0x5555555555555555
li x17, 0xffffffffffffff40
li x18, 0x10
li x19, 0x10
li x20, 0xffffffffaaaaaac5
csrrs x13, fflags, x0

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
