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
li x13, 0xadfaa88fae06c669
li x14, 0x97b133b6462b6c8a
li x15, 0x6edbcecd72c84dc1
li x16, 0x9d78f02f50c2e8b0
li x17, 0x6f7611aa693f32b1
li x18, 0x8d9ce460cf637d79
li x19, 0x13bba55b10074ffb
li x20, 0x8fed22550122ec6d
li x8, 0x4bdf12e939ef4b3d
fmv.d.x f13, x8
li x8, 0xc371fb22e4c7fd4b
fmv.d.x f14, x8
li x8, 0x79c204f0db75422d
fmv.d.x f15, x8
li x8, 0x2d60d219cd88362b
fmv.d.x f16, x8
li x8, 0xa995e2bf7b05b576
fmv.d.x f17, x8
li x8, 0xa45d7c759bab27aa
fmv.d.x f18, x8
li x8, 0x5aac598ac040993e
fmv.d.x f19, x8
li x8, 0x829a71a550d68ff
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb8bc3d5646cd3093
sd x10, 0(x9)
li x10, 0xce7618185d4fd9d4
sd x10, 8(x9)
li x10, 0x703a4a9515a20661
sd x10, 16(x9)
li x10, 0x198cd8605cd12698
sd x10, 24(x9)
li x10, 0x8611317701d31db9
sd x10, 32(x9)
li x10, 0x3b3806206d4dfbc1
sd x10, 40(x9)
li x10, 0xd91e9f14f305e1f5
sd x10, 48(x9)
li x10, 0xa41ba33df2e23f7b
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x26
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffc1
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffe1
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x14
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x1e
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffa3
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x4bdf12e939ef4b3d
fmv.d.x f13, x8
li x8, 0xc371fb22e4c7fd4b
fmv.d.x f14, x8
li x8, 0xffffffff7fc00000
fmv.d.x f15, x8
li x8, 0xffffffff7fc00000
fmv.d.x f16, x8
li x8, 0xa995e2bf7b05b576
fmv.d.x f17, x8
li x8, 0xffffffff7f800001
fmv.d.x f18, x8
li x8, 0x5aac598ac040993e
fmv.d.x f19, x8
li x8, 0x829a71a550d68ff
fmv.d.x f20, x8
li x8, 0x7f800001
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0xffffffff7ffffff8
li x14, 0x7fffffffffffffff
li x15, 0xffffffffffffffff
li x16, 0x10
li x17, 0x7
li x18, 0xffffffffffffffff
li x19, 0xffffffffffffffff
li x20, 0x0
fdiv.s f19, f19, f13, dyn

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
