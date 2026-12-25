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
li x13, 0x7568fca19e37243
li x14, 0x85d8d70d779e221
li x15, 0x1c6e95c4bfb9c9b
li x16, 0x76c8f54c611518c1
li x17, 0x6751a952390d94c8
li x18, 0x890a9c761c358e74
li x19, 0x121e5e4b6ea8c1b2
li x20, 0xb29c02b23c588f1
li x8, 0x612c8b6df7cfd70e
fmv.d.x f13, x8
li x8, 0x9705d9608fe9eb8f
fmv.d.x f14, x8
li x8, 0xb6556b7f2356a6bc
fmv.d.x f15, x8
li x8, 0x2d13934ef1348d63
fmv.d.x f16, x8
li x8, 0x96c3e719c084f1d3
fmv.d.x f17, x8
li x8, 0x950233bc10ada55a
fmv.d.x f18, x8
li x8, 0xaa33c01b845b3950
fmv.d.x f19, x8
li x8, 0xff5357c9c4489cae
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8fc587409079a01e
sd x10, 0(x9)
li x10, 0x52e5da5dcf9156
sd x10, 8(x9)
li x10, 0x794c72abb4257a26
sd x10, 16(x9)
li x10, 0x2b88fd2411a8108f
sd x10, 24(x9)
li x10, 0x7ddd66899c7b6524
sd x10, 32(x9)
li x10, 0xd37b454135dcbfc
sd x10, 40(x9)
li x10, 0x70ddef8577eedb2e
sd x10, 48(x9)
li x10, 0x87d8a7bc4743e056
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
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x26
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffa8
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x65
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x66
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x54
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x37
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8000000000000000
fmv.d.x f13, x8
li x8, 0x8000000000000000
fmv.d.x f14, x8
li x8, 0x7ff8000000000000
fmv.d.x f15, x8
li x8, 0x0
fmv.d.x f16, x8
li x8, 0xffffffffffffffff
fmv.d.x f17, x8
li x8, 0x7ff8000000000000
fmv.d.x f18, x8
li x8, 0x7ff8000000000000
fmv.d.x f19, x8
li x8, 0xffffffff7fc00000
fmv.d.x f20, x8
li x8, 0x0
li x9, 0x8fffffbd
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0xaaaaaaaaaaaaaaaa
li x14, 0x11
li x15, 0x11
li x16, 0x7fffffff
li x17, 0x2aaaaaaa
li x18, 0x11
li x19, 0xffffffff80000000
li x20, 0xfffffffffffffffa
fsqrt.s f20, f18, rne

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
