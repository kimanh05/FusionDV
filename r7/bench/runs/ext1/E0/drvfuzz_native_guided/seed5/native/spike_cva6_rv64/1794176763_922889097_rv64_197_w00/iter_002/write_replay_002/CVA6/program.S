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
li x13, 0x4bbaf65f60610032
li x14, 0xe566dcf64487cd48
li x15, 0x4918c733f4525d6b
li x16, 0x7baca64c12f89766
li x17, 0x2a79f7935c9553cb
li x18, 0x50cb1d20ae4fa416
li x19, 0xc217d3b140634d2d
li x20, 0x11e9cca674cfb977
li x8, 0x824ef3bf5afc71b9
fmv.d.x f13, x8
li x8, 0xcda8b52651a96f93
fmv.d.x f14, x8
li x8, 0x7c4fde2b2e8970fa
fmv.d.x f15, x8
li x8, 0x75e262cbb537f30
fmv.d.x f16, x8
li x8, 0x27421bf22a832a18
fmv.d.x f17, x8
li x8, 0x81e7209b54d310c8
fmv.d.x f18, x8
li x8, 0xc503dfc4d256f951
fmv.d.x f19, x8
li x8, 0x66f582436caf27bf
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x448af03a7b0a0d20
sd x10, 0(x9)
li x10, 0xbfbdf101a6c5a77b
sd x10, 8(x9)
li x10, 0xb6b8fdb8db58c385
sd x10, 16(x9)
li x10, 0x61d7f8f24b57f5f2
sd x10, 24(x9)
li x10, 0x452577a0cb06f6f3
sd x10, 32(x9)
li x10, 0xdb29659a1f9bfe53
sd x10, 40(x9)
li x10, 0xfdcb028e4cb6b71f
sd x10, 48(x9)
li x10, 0x64c6d1d34d4c6f3b
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffff8a
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffbf
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x57
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x1f
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffff9a
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x65
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x29
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x1f
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffb7
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x64
sb x9, 0(x8)
li x8, 0x824ef3bf5afc71b9
fmv.d.x f13, x8
li x8, 0xcda8b52651a96f93
fmv.d.x f14, x8
li x8, 0xffffffff00000000
fmv.d.x f15, x8
li x8, 0x8000000000000000
fmv.d.x f16, x8
li x8, 0xffffffff3f800000
fmv.d.x f17, x8
li x8, 0x7fefffffffffffff
fmv.d.x f18, x8
li x8, 0x0
fmv.d.x f19, x8
li x8, 0xffffffff00000001
fmv.d.x f20, x8
li x8, 0x1
li x9, 0x8fffffd4
li x10, 0x8fffffd2
li x11, 0x0
li x12, 0x8fffffd0
li x13, 0x8000000000000025
li x14, 0x0
li x15, 0x7fffffffffffffdb
li x16, 0xffffffffffffffff
li x17, 0x0
li x18, 0x17
li x19, 0x17
li x20, 0x1
fsqrt.s f17, f20, rup # Post data-sensitive cleanup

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
