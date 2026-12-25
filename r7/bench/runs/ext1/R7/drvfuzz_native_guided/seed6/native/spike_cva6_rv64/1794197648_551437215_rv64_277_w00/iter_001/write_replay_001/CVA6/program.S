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
li x13, 0xcc8f378014e01072
li x14, 0x1c60fb4987320d3f
li x15, 0xea398b9adf0fefc1
li x16, 0x969339a2a05b6b81
li x17, 0x2d8a5eaa750ed1af
li x18, 0x2731793f8a9780c4
li x19, 0x1594f789452715f3
li x20, 0x93c15a59e6a700ea
li x8, 0xded42268b520d2f7
fmv.d.x f13, x8
li x8, 0x2bbd5130b3b97210
fmv.d.x f14, x8
li x8, 0xd308be89d3a45515
fmv.d.x f15, x8
li x8, 0xa7a15eb04cdca594
fmv.d.x f16, x8
li x8, 0x4c95cc70512209c2
fmv.d.x f17, x8
li x8, 0xf11ac6d9c8704db1
fmv.d.x f18, x8
li x8, 0x95c87b5957963589
fmv.d.x f19, x8
li x8, 0x88313c0d2133bf68
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xdf7846e5d3b5f18a
sd x10, 0(x9)
li x10, 0xe387da071013f459
sd x10, 8(x9)
li x10, 0x9724b6b898aecb58
sd x10, 16(x9)
li x10, 0x81da159ec53a1180
sd x10, 24(x9)
li x10, 0xe8ba2771e0166d16
sd x10, 32(x9)
li x10, 0x1a2cda560b1d62cf
sd x10, 40(x9)
li x10, 0xe7011564cdc5126f
sd x10, 48(x9)
li x10, 0xc8228c40857001e3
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
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffae
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x27
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0xab30523b8fb97905
fmv.d.x f13, x8
li x8, 0xffffffff3f800000
fmv.d.x f14, x8
li x8, 0x5555555555555555
fmv.d.x f15, x8
li x8, 0x7ff8000000000000
fmv.d.x f16, x8
li x8, 0xffffffff7f800001
fmv.d.x f17, x8
li x8, 0x7ff8000000000000
fmv.d.x f18, x8
li x8, 0xffffffff5eaaaaaa
fmv.d.x f19, x8
li x8, 0x7ff8000000000000
fmv.d.x f20, x8
li x8, 0x7ff8000000000000
li x9, 0x0
li x10, 0x0
li x11, 0x8fffffac
li x12, 0x8fffffad
li x13, 0x0
li x14, 0xffffffffffffffff
li x15, 0x7fffffffffffffff
li x16, 0x11
li x17, 0x11
li x18, 0x11
li x19, 0x11
li x20, 0x5555555555555555
fdiv.s f15, f13, f16, dyn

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
