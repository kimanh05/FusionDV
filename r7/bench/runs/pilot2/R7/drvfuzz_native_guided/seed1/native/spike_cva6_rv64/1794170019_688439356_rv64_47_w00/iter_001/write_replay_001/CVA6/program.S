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
li x13, 0xfebddb6dc76dbe0e
li x14, 0x43c5e282667d475e
li x15, 0xa938784e97e33828
li x16, 0x946a96498d84a355
li x17, 0x3b8a5ce4d1f2c423
li x18, 0xfbdb4f1a202cd928
li x19, 0x98b87e413f4eaf5e
li x20, 0xf183d882697c4c55
li x8, 0x70fbee7ba5ac7c5c
fmv.d.x f13, x8
li x8, 0x8a790765f9f9528
fmv.d.x f14, x8
li x8, 0xdb4896faf2251dc2
fmv.d.x f15, x8
li x8, 0xf614a208155168af
fmv.d.x f16, x8
li x8, 0x4d48070b969296c0
fmv.d.x f17, x8
li x8, 0xd88c695493cc9ddd
fmv.d.x f18, x8
li x8, 0x5beec6dcf04395f0
fmv.d.x f19, x8
li x8, 0x7d283ee9f24a9e17
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x69d290f86654ce36
sd x10, 0(x9)
li x10, 0xf34cba7bd082daa6
sd x10, 8(x9)
li x10, 0xcb1d7029b2e0e54c
sd x10, 16(x9)
li x10, 0x41af832eb3cbf3f2
sd x10, 24(x9)
li x10, 0xf505f5b825f962b9
sd x10, 32(x9)
li x10, 0xed06daec86dd0d11
sd x10, 40(x9)
li x10, 0x611dfe662d018121
sd x10, 48(x9)
li x10, 0xb18a620a999f39b
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x36
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x54
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x66
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x29
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x66
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xb
sb x9, 0(x8)
li x8, 0xffffffff7fc00000
fmv.d.x f13, x8
li x8, 0x4031000000000000
fmv.d.x f14, x8
li x8, 0x7ff8000000000000
fmv.d.x f15, x8
li x8, 0x43e0000000000000
fmv.d.x f16, x8
li x8, 0xffffffff7fc00000
fmv.d.x f17, x8
li x8, 0x7ff8000000000000
fmv.d.x f18, x8
li x8, 0x440000
fmv.d.x f19, x8
li x8, 0x7ff8000000000000
fmv.d.x f20, x8
li x8, 0x8fffffcf
li x9, 0x0
li x10, 0x8fffffb4
li x11, 0x8fffffc5
li x12, 0x0
li x13, 0x0
li x14, 0xffffffffffffffff
li x15, 0x11
li x16, 0x0
li x17, 0x11
li x18, 0x0
li x19, 0xffffffffffffffff
li x20, 0x1
csrrs x20, fflags, x0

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
