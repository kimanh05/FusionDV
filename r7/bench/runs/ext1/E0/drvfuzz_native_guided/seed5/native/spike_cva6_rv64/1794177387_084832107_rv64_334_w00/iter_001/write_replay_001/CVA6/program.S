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
li x13, 0xd1c464d1b87eb17a
li x14, 0xbc8363c84addea95
li x15, 0xb4b59c12060395db
li x16, 0x848e7a8a37635bc5
li x17, 0xb5e182b1588db963
li x18, 0x71caaabd6bf1c12d
li x19, 0x29fdfdb0a6966178
li x20, 0x1ae87fe0e85cb527
li x8, 0x7c9841650e79ac4
fmv.d.x f13, x8
li x8, 0x6cc7341b49026355
fmv.d.x f14, x8
li x8, 0x639445a3b57c955b
fmv.d.x f15, x8
li x8, 0x53c71b68f37c813d
fmv.d.x f16, x8
li x8, 0x675a365053245cfb
fmv.d.x f17, x8
li x8, 0x235ab24bb0285fdf
fmv.d.x f18, x8
li x8, 0x9149d5b44f184887
fmv.d.x f19, x8
li x8, 0x4224798b1404f963
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3234d976718e686b
sd x10, 0(x9)
li x10, 0x6951695a9892523a
sd x10, 8(x9)
li x10, 0xea96abb72131e7c
sd x10, 16(x9)
li x10, 0x9c1aa521ada8996
sd x10, 24(x9)
li x10, 0x6f9d6faa3910aa84
sd x10, 32(x9)
li x10, 0xec5913b0f9d79c8c
sd x10, 40(x9)
li x10, 0x88a76c1bb42a7729
sd x10, 48(x9)
li x10, 0x99f734c6253dee40
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x1e
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xe
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffc1
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x9
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x29
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0xffffffff7fc00000
fmv.d.x f13, x8
li x8, 0x7ff0000000000001
fmv.d.x f14, x8
li x8, 0x7ff8000000000000
fmv.d.x f15, x8
li x8, 0xffffffff7f800000
fmv.d.x f16, x8
li x8, 0x7ff0000000000001
fmv.d.x f17, x8
li x8, 0x7ff8000000000000
fmv.d.x f18, x8
li x8, 0x7ff8000000000000
fmv.d.x f19, x8
li x8, 0xffffffff7f800000
fmv.d.x f20, x8
li x8, 0x7ff8000000000000
li x9, 0x8fffffc7
li x10, 0x8fffffab
li x11, 0x8fffffdc
li x12, 0x0
li x13, 0x8000000000000000
li x14, 0x10
li x15, 0x10
li x16, 0xffffffffffffffff
li x17, 0x8000000000000000
li x18, 0x0
li x19, 0x10
li x20, 0x200
fsqrt.s f19, f18, rup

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
