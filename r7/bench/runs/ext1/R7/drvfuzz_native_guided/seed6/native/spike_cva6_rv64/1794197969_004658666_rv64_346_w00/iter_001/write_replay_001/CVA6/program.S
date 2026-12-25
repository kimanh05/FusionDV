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
li x13, 0xb9feb0efa613538e
li x14, 0x67fbfd1798621742
li x15, 0xe04c5492618272c3
li x16, 0x537f3ffe8ecb7242
li x17, 0x3dffe17980235993
li x18, 0xd82caf6bfbf555fb
li x19, 0xe7700ae15d642d0b
li x20, 0xaafac8f7475627fb
li x8, 0x712fc6e45fa49a3a
fmv.d.x f13, x8
li x8, 0x65a0f087dfed93b4
fmv.d.x f14, x8
li x8, 0x287d8d247c574443
fmv.d.x f15, x8
li x8, 0x5296d12906bc7ef6
fmv.d.x f16, x8
li x8, 0xb5e84528de021d39
fmv.d.x f17, x8
li x8, 0x77f28bdf9f796c7
fmv.d.x f18, x8
li x8, 0xf13148d8e8d8f63e
fmv.d.x f19, x8
li x8, 0x4ad2b707b2aa8460
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7e24fa87a90da1b8
sd x10, 0(x9)
li x10, 0xc210b28cd888d9c4
sd x10, 8(x9)
li x10, 0xcee7fda9d97383b0
sd x10, 16(x9)
li x10, 0x26e90e1752fd8aa5
sd x10, 24(x9)
li x10, 0xd85c30754929401a
sd x10, 32(x9)
li x10, 0x63cb117eea276787
sd x10, 40(x9)
li x10, 0x6b1c788b66f87a20
sd x10, 48(x9)
li x10, 0xcda4bebdcac3bcfd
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
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffff8a
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x17
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xe
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x26
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x29
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x27
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x66
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x7ff8000000000000
fmv.d.x f13, x8
li x8, 0x7ff0000000000001
fmv.d.x f14, x8
li x8, 0x7ff8000000000000
fmv.d.x f15, x8
li x8, 0x7ff0000000000001
fmv.d.x f16, x8
li x8, 0x7ff0000000000001
fmv.d.x f17, x8
li x8, 0xffffffffff800000
fmv.d.x f18, x8
li x8, 0xffffffff7f800000
fmv.d.x f19, x8
li x8, 0xffffffff7f800000
fmv.d.x f20, x8
li x8, 0x7ff8000000000000
li x9, 0x8fffffa9
li x10, 0x8fffffb1
li x11, 0x8fffffcf
li x12, 0x0
li x13, 0x5555555555555555
li x14, 0x0
li x15, 0x11
li x16, 0x7fffffff
li x17, 0x0
li x18, 0x11
li x19, 0x5
li x20, 0x16000
csrrs x18, fflags, x0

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
