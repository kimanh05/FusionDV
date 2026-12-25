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
li x13, 0xd0a9438af314f607
li x14, 0x1569f7cdd11c91cf
li x15, 0x788e4becfbd6c296
li x16, 0xf494316cc9e30538
li x17, 0x95b6ac07591597e2
li x18, 0x2f19f018c33191ea
li x19, 0x21215467c64267a9
li x20, 0x8aed929114f5877c
li x8, 0xed90b55992f1e4c7
fmv.d.x f13, x8
li x8, 0x709978bba61c5cba
fmv.d.x f14, x8
li x8, 0xa4e976a4e623ec65
fmv.d.x f15, x8
li x8, 0xb6574acf25def563
fmv.d.x f16, x8
li x8, 0xe1ee47f0004bc884
fmv.d.x f17, x8
li x8, 0xf852b35ea54322
fmv.d.x f18, x8
li x8, 0x3f6ee0b52d17e317
fmv.d.x f19, x8
li x8, 0xb386320ada212b14
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x68e26ddbbaa05ef5
sd x10, 0(x9)
li x10, 0x586b66b3389be982
sd x10, 8(x9)
li x10, 0x169cb0159afa076f
sd x10, 16(x9)
li x10, 0xab9a89c93ff52cdf
sd x10, 24(x9)
li x10, 0x9afc91a7a2927498
sd x10, 32(x9)
li x10, 0x8342bfd4894b56d6
sd x10, 40(x9)
li x10, 0xd54e147940e73fea
sd x10, 48(x9)
li x10, 0x35bae2093e8751d4
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x66
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffff9a
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffff9a
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffff9a
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffbf
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x14
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x9
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x35
sb x9, 0(x8)
li x8, 0x7ff8000000000000
fmv.d.x f13, x8
li x8, 0xffffffff7fc00000
fmv.d.x f14, x8
li x8, 0x43e0000000000000
fmv.d.x f15, x8
li x8, 0x7ff8000000000000
fmv.d.x f16, x8
li x8, 0xffffffff7fc00000
fmv.d.x f17, x8
li x8, 0xffffffff7fc00000
fmv.d.x f18, x8
li x8, 0x3f6ee0b52d17e317
fmv.d.x f19, x8
li x8, 0xffffffff007fffff
fmv.d.x f20, x8
li x8, 0x7fc00000
li x9, 0x8fffffb9
li x10, 0x0
li x11, 0x8fffffb5
li x12, 0x0
li x13, 0xffffffffffffffff
li x14, 0x8000000000000000
li x15, 0x5555555b
li x16, 0x4c000000000000
li x17, 0x8000000000000000
li x18, 0x0
li x19, 0x13
li x20, 0x8000000000000000
fsqrt.s f15, f19, dyn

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
