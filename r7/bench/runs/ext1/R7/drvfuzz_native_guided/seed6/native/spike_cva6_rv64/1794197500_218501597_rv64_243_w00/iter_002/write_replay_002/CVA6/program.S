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
li x13, 0xf1fcc9c23d0a0fdd
li x14, 0x10fe467413e969d
li x15, 0x5dc2d1658b931b7b
li x16, 0x6c7a2783e4c998f6
li x17, 0x9040433e46c5085e
li x18, 0xd6230857f29856f3
li x19, 0xb97bc15d08d1b689
li x20, 0xb9d801043fa3e7b9
li x8, 0xb5b294e534e67d97
fmv.d.x f13, x8
li x8, 0x4252b75c7b7143a4
fmv.d.x f14, x8
li x8, 0x90cc8e9aa8357a15
fmv.d.x f15, x8
li x8, 0x7f414fdab8335c2d
fmv.d.x f16, x8
li x8, 0xee95794bf0a324e5
fmv.d.x f17, x8
li x8, 0x6f004d744bc33523
fmv.d.x f18, x8
li x8, 0x4289088a34978f04
fmv.d.x f19, x8
li x8, 0x96188b754bd08d2e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x68bd36d68ad86105
sd x10, 0(x9)
li x10, 0x26392c1f0bce5e97
sd x10, 8(x9)
li x10, 0x86224b0f49fa7d52
sd x10, 16(x9)
li x10, 0x44c2df3fb3f5e526
sd x10, 24(x9)
li x10, 0x8ba381776cb13b19
sd x10, 32(x9)
li x10, 0xbde2bd2944fae49f
sd x10, 40(x9)
li x10, 0x330305337e8d42f5
sd x10, 48(x9)
li x10, 0x744ac3a3e9811c04
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffff8a
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x36
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x1f
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x26
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xf
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x26
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffa3
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x29
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffa3
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x74
sb x9, 0(x8)
li x8, 0xb5b294e534e67d97
fmv.d.x f13, x8
li x8, 0xffffffff80000000
fmv.d.x f14, x8
li x8, 0xffffffff7fc00000
fmv.d.x f15, x8
li x8, 0xffffffff00000000
fmv.d.x f16, x8
li x8, 0xffffffff00000000
fmv.d.x f17, x8
li x8, 0x6f004d744bc33523
fmv.d.x f18, x8
li x8, 0x7ff8000000000000
fmv.d.x f19, x8
li x8, 0xffffffffff800001
fmv.d.x f20, x8
li x8, 0x8fffffc8
li x9, 0x0
li x10, 0x0
li x11, 0x8fffffb9
li x12, 0x0
li x13, 0x8000000000000000
li x14, 0x10
li x15, 0xffffffffffffffff
li x16, 0x0
li x17, 0x10
li x18, 0x0
li x19, 0xb97bc15d08d1b689
li x20, 0x10
fsqrt.s f16, f13, rtz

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
