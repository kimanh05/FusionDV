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
li x13, 0x2f625818f45a92ed
li x14, 0x9ea8d98422c6cd8d
li x15, 0x4ea5aa37747db720
li x16, 0x57da2bf816525674
li x17, 0xca90045d6ebc8cf5
li x18, 0xeb653c0e86e8ba0d
li x19, 0xc11ffee14f08dfc9
li x20, 0x1b0b1ecc446ce5da
li x8, 0x61ddb37f9eb2957f
fmv.d.x f13, x8
li x8, 0x48636aadb6bbec97
fmv.d.x f14, x8
li x8, 0x203d29d4d0043ef6
fmv.d.x f15, x8
li x8, 0xc7025c768a168470
fmv.d.x f16, x8
li x8, 0x83711ce13da8a630
fmv.d.x f17, x8
li x8, 0xebffb865c0058afa
fmv.d.x f18, x8
li x8, 0xe270da7ebcd6b90b
fmv.d.x f19, x8
li x8, 0x48e037cc3dd7504c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4e6e203015dbd703
sd x10, 0(x9)
li x10, 0xf45031f48fc6f2d2
sd x10, 8(x9)
li x10, 0x9920a6b7ef790df4
sd x10, 16(x9)
li x10, 0x6775c495cd2074c
sd x10, 24(x9)
li x10, 0x6aa4bae6e5e80706
sd x10, 32(x9)
li x10, 0x910dab65b5e643c6
sd x10, 40(x9)
li x10, 0x8b16aed99e61c79a
sd x10, 48(x9)
li x10, 0x507867d7144e7604
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x6e
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffb7
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x65
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffff9a
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffae
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x14
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x50
sb x9, 0(x8)
li x8, 0x61ddb37f9eb2957f
fmv.d.x f13, x8
li x8, 0xe280da7ebcd6b90b
fmv.d.x f14, x8
li x8, 0xffffffff80000000
fmv.d.x f15, x8
li x8, 0xc7025c768a168470
fmv.d.x f16, x8
li x8, 0xffffffff00000000
fmv.d.x f17, x8
li x8, 0x7ff8000000000000
fmv.d.x f18, x8
li x8, 0xe270da7ebcd6b90b
fmv.d.x f19, x8
li x8, 0x7ff0000000000001
fmv.d.x f20, x8
li x8, 0x0
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0xffffffffaa000000
li x14, 0x7fffffffffffffff
li x15, 0xffffffffffffffff
li x16, 0x285
li x17, 0xffffffff80000000
li x18, 0x8000000000000000
li x19, 0xffffffffaaaaaab0
li x20, 0x1
fdiv.s f20, f19, f18, rne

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
