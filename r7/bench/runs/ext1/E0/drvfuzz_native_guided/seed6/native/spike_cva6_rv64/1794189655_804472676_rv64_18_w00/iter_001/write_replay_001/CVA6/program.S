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
li x13, 0x75721f8ef1dc65a5
li x14, 0x953a855768653f5
li x15, 0x51a8f5a7f7719fd8
li x16, 0x439e9012e7b3554a
li x17, 0xca96b06b4bcd68f3
li x18, 0xe7d572c24bf80c38
li x19, 0xca0813deeea6e7bc
li x20, 0x3d37df146eb80e85
li x8, 0xdeaaff7e048723b6
fmv.d.x f13, x8
li x8, 0x686d2f69b8e1a084
fmv.d.x f14, x8
li x8, 0x361f515528172fa4
fmv.d.x f15, x8
li x8, 0xd95a1281e0d14eb5
fmv.d.x f16, x8
li x8, 0x3af980b4bff64f1c
fmv.d.x f17, x8
li x8, 0x7d1edd3434d66343
fmv.d.x f18, x8
li x8, 0x14984e80fb5682c1
fmv.d.x f19, x8
li x8, 0x91ec78848d48b0fd
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3b5d6cda6ce0428a
sd x10, 0(x9)
li x10, 0x8929b3404659b39f
sd x10, 8(x9)
li x10, 0xc62f23daa0cb6e67
sd x10, 16(x9)
li x10, 0xf79f226094687923
sd x10, 24(x9)
li x10, 0xa4aff3a1fd12e430
sd x10, 32(x9)
li x10, 0xb875f5046b0d254
sd x10, 40(x9)
li x10, 0x186dbbb181b4a29c
sd x10, 48(x9)
li x10, 0xa523b5005001f4c5
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffff8a
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x29
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x6e
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x23
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x23
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x54
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x5f
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x23
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x7ff0000000000001
fmv.d.x f13, x8
li x8, 0x4000000000000000
fmv.d.x f14, x8
li x8, 0x7ff0000000000001
fmv.d.x f15, x8
li x8, 0xffffffff7fc00000
fmv.d.x f16, x8
li x8, 0xffffffffd47356fd
fmv.d.x f17, x8
li x8, 0xffffffff7f800001
fmv.d.x f18, x8
li x8, 0xffffffff1dac9b71
fmv.d.x f19, x8
li x8, 0xffffffff7fc00000
fmv.d.x f20, x8
li x8, 0xd47356fd
li x9, 0x8fffffbc
li x10, 0x0
li x11, 0x8fffffce
li x12, 0x0
li x13, 0x5555555555555556
li x14, 0xffffffffffffffff
li x15, 0x13
li x16, 0x0
li x17, 0x13
li x18, 0x13
li x19, 0x8000
li x20, 0x3
fdiv.s f19, f19, f17, dyn # Post data-sensitive cleanup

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
