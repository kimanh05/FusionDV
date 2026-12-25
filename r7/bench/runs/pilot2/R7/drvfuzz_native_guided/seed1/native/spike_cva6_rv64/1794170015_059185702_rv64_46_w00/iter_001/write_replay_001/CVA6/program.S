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
li x13, 0x7a192a80ae1a103f
li x14, 0x5de3c8be08a0871e
li x15, 0xd0f635152590fe90
li x16, 0x7f69647a5ae19c3
li x17, 0x43eb49d55b03805e
li x18, 0xc349740f71ff24ea
li x19, 0xb784548012d7022e
li x20, 0x5204e9cfe017d733
li x8, 0x96a738eb80c1d34
fmv.d.x f13, x8
li x8, 0x35fea5dda4b324ee
fmv.d.x f14, x8
li x8, 0x4a867a0f2c330ac0
fmv.d.x f15, x8
li x8, 0x36a2c72944d5b64a
fmv.d.x f16, x8
li x8, 0x97eaa002f8910e75
fmv.d.x f17, x8
li x8, 0xe8510af1dcb4333d
fmv.d.x f18, x8
li x8, 0x404b0adc24386820
fmv.d.x f19, x8
li x8, 0x353122d51a2802ca
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf9e4329cb291f456
sd x10, 0(x9)
li x10, 0x8f765a356f38bc43
sd x10, 8(x9)
li x10, 0x72dc0b670b1ac709
sd x10, 16(x9)
li x10, 0xd24c7a49c05cab09
sd x10, 24(x9)
li x10, 0x7bb6c589ce4749f7
sd x10, 32(x9)
li x10, 0xe8d5517641e83be8
sd x10, 40(x9)
li x10, 0xaaff502e3a45ec5a
sd x10, 48(x9)
li x10, 0xb0ad5cab4bb07852
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x9
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x9
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffad
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0xffffffff7fc00000
fmv.d.x f13, x8
li x8, 0x7ff8000000000000
fmv.d.x f14, x8
li x8, 0x7ff0000000000001
fmv.d.x f15, x8
li x8, 0xffffffff80000000
fmv.d.x f16, x8
li x8, 0xffffffff7fc00000
fmv.d.x f17, x8
li x8, 0x7ff8000000000000
fmv.d.x f18, x8
li x8, 0xffffffff9b9d36c3
fmv.d.x f19, x8
li x8, 0xffffffff0999563a
fmv.d.x f20, x8
li x8, 0x7ff0000000000001
li x9, 0x8fffffcf
li x10, 0x8fffffb1
li x11, 0x0
li x12, 0x8fffffbd
li x13, 0x1
li x14, 0x1a
li x15, 0x1b
li x16, 0x0
li x17, 0x200
li x18, 0x1a
li x19, 0x0
li x20, 0x0
fsqrt.s f19, f15, dyn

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
