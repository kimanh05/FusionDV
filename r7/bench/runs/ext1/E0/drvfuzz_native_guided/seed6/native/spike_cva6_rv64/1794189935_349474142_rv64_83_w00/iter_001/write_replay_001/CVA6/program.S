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
li x13, 0x49ca67a624ccceb0
li x14, 0x8daefd902ad323ed
li x15, 0x49b699ca6d26aaba
li x16, 0x16b2f3e34688f17
li x17, 0x1264714dd0f48d68
li x18, 0x1106b0c36e9abccc
li x19, 0xf1bc6f8815058e7c
li x20, 0x887393428ee0b4e2
li x8, 0x9e585260bec062f7
fmv.d.x f13, x8
li x8, 0xab89392d5665aaa1
fmv.d.x f14, x8
li x8, 0x29e0796babcb2df7
fmv.d.x f15, x8
li x8, 0x8c8654cb9d395b7c
fmv.d.x f16, x8
li x8, 0x43135d4166cf5f30
fmv.d.x f17, x8
li x8, 0xab9bbba9baca57b8
fmv.d.x f18, x8
li x8, 0x87522a2b3bb37148
fmv.d.x f19, x8
li x8, 0x85711c7649281325
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa03c4d0c38765232
sd x10, 0(x9)
li x10, 0xd38c1232c5e68c33
sd x10, 8(x9)
li x10, 0xdc85ac0760800ff5
sd x10, 16(x9)
li x10, 0xedbd00ca2283668d
sd x10, 24(x9)
li x10, 0xcdd2f94b04bac5ba
sd x10, 32(x9)
li x10, 0x68358dfa79b5587e
sd x10, 40(x9)
li x10, 0x5d3366328ab7e766
sd x10, 48(x9)
li x10, 0xc03ae2aaeb6c7b3c
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xf
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x66
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x66
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffb7
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffff8a
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x66
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffeb
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x7fefffffffffffff
fmv.d.x f13, x8
li x8, 0xfffffffffffff
fmv.d.x f14, x8
li x8, 0x1
fmv.d.x f15, x8
li x8, 0x7ff0000000000000
fmv.d.x f16, x8
li x8, 0xfffffffffffff
fmv.d.x f17, x8
li x8, 0xffffffff00000000
fmv.d.x f18, x8
li x8, 0x7fefffffffffffff
fmv.d.x f19, x8
li x8, 0xffffffff5d883586
fmv.d.x f20, x8
li x8, 0x1
li x9, 0x8fffffb1
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0x5555555555555555
li x14, 0x7
li x15, 0x0
li x16, 0x3
li x17, 0x7
li x18, 0x0
li x19, 0x3
li x20, 0x887393428ee0b4e2
fsqrt.s f20, f16, dyn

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
