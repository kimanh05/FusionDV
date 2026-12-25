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
li x13, 0xb6a50a812b941651
li x14, 0xdc6723494692cf75
li x15, 0xbd0d8171dcf08757
li x16, 0x8667f90fcc399441
li x17, 0x6d4e7fa25b16f3cf
li x18, 0xbef2198e44462158
li x19, 0x10a7e10c01548353
li x20, 0x45c03192cf378b04
li x8, 0x17868075f30d1cf6
fmv.d.x f13, x8
li x8, 0xf5d2c46c5ef4e250
fmv.d.x f14, x8
li x8, 0x86a90dc9b9b2215f
fmv.d.x f15, x8
li x8, 0x6a16e441a4dae1e6
fmv.d.x f16, x8
li x8, 0x3ed471b43b42c6df
fmv.d.x f17, x8
li x8, 0xbc25ed37671bbeaf
fmv.d.x f18, x8
li x8, 0xdad9ca188c586241
fmv.d.x f19, x8
li x8, 0x4e0931efd6ef1291
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x94b66c767106825f
sd x10, 0(x9)
li x10, 0x8cdff01146e91bfa
sd x10, 8(x9)
li x10, 0xaaeaa32f1a811126
sd x10, 16(x9)
li x10, 0xc072aa621108a2a5
sd x10, 24(x9)
li x10, 0x7f84e962433b0c51
sd x10, 32(x9)
li x10, 0x53765683d5c058a4
sd x10, 40(x9)
li x10, 0xe2b34b4fb7e6e6ab
sd x10, 48(x9)
li x10, 0x60d42a2a0e48060d
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x5f
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x26
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffa3
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffb7
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xe
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x60
sb x9, 0(x8)
li x8, 0x7ff8000000000000
fmv.d.x f13, x8
li x8, 0xffffffff00000001
fmv.d.x f14, x8
li x8, 0xaaa2d85a4ec62eb8
fmv.d.x f15, x8
li x8, 0xffffffff7f7fffff
fmv.d.x f16, x8
li x8, 0x7ff8000000000000
fmv.d.x f17, x8
li x8, 0xffffffff41880000
fmv.d.x f18, x8
li x8, 0x43d061ce0594e5b5
fmv.d.x f19, x8
li x8, 0x46b41f26b0b31c39
fmv.d.x f20, x8
li x8, 0x7ff0000000000001
li x9, 0x8fffffc9
li x10, 0x0
li x11, 0x0
li x12, 0x8fffffb1
li x13, 0x11
li x14, 0x11
li x15, 0x418738165396d3b8
li x16, 0x11
li x17, 0x11
li x18, 0x0
li x19, 0x11
li x20, 0x0
fsqrt.s f17, f13, dyn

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
