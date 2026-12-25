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
li x13, 0x3c99eacf646744af
li x14, 0x590e47ac1c550b6e
li x15, 0xc3525ede60aaf7cf
li x16, 0xbe7130ea55c64abd
li x17, 0xce7c18ac70d8f941
li x18, 0x7c52c66637d59f69
li x19, 0x5136e0bb3ba37550
li x20, 0x70a1287591bb3f43
li x8, 0xe2d197279e01f3b
fmv.d.x f13, x8
li x8, 0xdee18c0b25f992f6
fmv.d.x f14, x8
li x8, 0x50c0d2a87424d24e
fmv.d.x f15, x8
li x8, 0x407fe292b62d5d5f
fmv.d.x f16, x8
li x8, 0x317fb87cee5d09c6
fmv.d.x f17, x8
li x8, 0xe6da2a0920fa38f1
fmv.d.x f18, x8
li x8, 0x718a983087ea342d
fmv.d.x f19, x8
li x8, 0x19f1d7033116504e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf18ed84e772daf4a
sd x10, 0(x9)
li x10, 0x48c8650ed4f4af62
sd x10, 8(x9)
li x10, 0x258ae6d63799a5cd
sd x10, 16(x9)
li x10, 0x95263fc238c35333
sd x10, 24(x9)
li x10, 0xcc0135629b93361a
sd x10, 32(x9)
li x10, 0x796d79934639282a
sd x10, 40(x9)
li x10, 0xfe1e16b1e751d2a6
sd x10, 48(x9)
li x10, 0x3aefe0c7ede789da
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xe
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x65
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x37
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffff8a
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x26
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x36
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x1e
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x41d5555555400000
fmv.d.x f13, x8
li x8, 0xdee18c0b25f992f6
fmv.d.x f14, x8
li x8, 0xffffffff00000000
fmv.d.x f15, x8
li x8, 0x8000000000000000
fmv.d.x f16, x8
li x8, 0xffffffff7fc00000
fmv.d.x f17, x8
li x8, 0xffffffff7fc00000
fmv.d.x f18, x8
li x8, 0xffffffff00000001
fmv.d.x f19, x8
li x8, 0x8000000000000000
fmv.d.x f20, x8
li x8, 0x1
li x9, 0x8fffffc1
li x10, 0x8fffffcb
li x11, 0x8fffffb0
li x12, 0x8fffffc1
li x13, 0x10
li x14, 0xfffffffff9000000
li x15, 0x1
li x16, 0x10
li x17, 0x10
li x18, 0x0
li x19, 0x10
li x20, 0x90
fsqrt.s f16, f19, rdn # Post data-sensitive cleanup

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
