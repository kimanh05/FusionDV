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
li x13, 0x1750220e2b7a461b
li x14, 0x83fd649ea9072dbe
li x15, 0x4ad9877c2770f377
li x16, 0x3e5ce5d8d886779d
li x17, 0xd4abf35a130309d5
li x18, 0x519351e97e3ec65b
li x19, 0xaf01e4ebe4be6281
li x20, 0xce482872ba47a066
li x8, 0x6acc9de379414323
fmv.d.x f13, x8
li x8, 0xdf1cb9a138397ed3
fmv.d.x f14, x8
li x8, 0xea1136651635b340
fmv.d.x f15, x8
li x8, 0x2340f2c041cd0a4a
fmv.d.x f16, x8
li x8, 0x9d8401d1406bcc62
fmv.d.x f17, x8
li x8, 0x8a42c0111590287
fmv.d.x f18, x8
li x8, 0xffb830e438389c18
fmv.d.x f19, x8
li x8, 0xba0adc55418980
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6f7319ee1210cbf6
sd x10, 0(x9)
li x10, 0x7f34836798c80bf5
sd x10, 8(x9)
li x10, 0xe960673240bc581d
sd x10, 16(x9)
li x10, 0x1566a2b684e9998f
sd x10, 24(x9)
li x10, 0xd104963304bbf202
sd x10, 32(x9)
li x10, 0x4c4c35c639330170
sd x10, 40(x9)
li x10, 0x439b54d040e01f63
sd x10, 48(x9)
li x10, 0x303b5f2e93fe5631
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x66
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x1f
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x54
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x5f
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x30
sb x9, 0(x8)
li x8, 0x6acc9de379414323
fmv.d.x f13, x8
li x8, 0xffffffff7fc00000
fmv.d.x f14, x8
li x8, 0xea1136651635b340
fmv.d.x f15, x8
li x8, 0xffb830e438389c17
fmv.d.x f16, x8
li x8, 0x7ff0000000000001
fmv.d.x f17, x8
li x8, 0xffffffff9569e9f1
fmv.d.x f18, x8
li x8, 0xffffffff64868cf0
fmv.d.x f19, x8
li x8, 0xba0adc55418980
fmv.d.x f20, x8
li x8, 0x64868cf0
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0x7fffffeb
li x14, 0x7fffffff
li x15, 0x35167883d88f0c8a
li x16, 0x3e5ce5d8d886779d
li x17, 0x1
li x18, 0x7ff0000000000001
li x19, 0xaf01e4ebe4be6281
li x20, 0x11
fdiv.s f15, f18, f19, rdn # Post data-sensitive cleanup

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
