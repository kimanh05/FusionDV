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
li x13, 0x9915910eef8a7f9f
li x14, 0xd0b4b0a1cb3e81da
li x15, 0x1c8db8cdbe9eef30
li x16, 0xfe91d5c9ac46236e
li x17, 0x3e69ab4c9251e321
li x18, 0x4e4997b620a93a54
li x19, 0x3008103d27d9f6bb
li x20, 0x1d61b60b6561cf5c
li x8, 0xdc1087dc859e173b
fmv.d.x f13, x8
li x8, 0xf5301dd122a6e93a
fmv.d.x f14, x8
li x8, 0xa7f8a44d42388975
fmv.d.x f15, x8
li x8, 0x13b6cbf6b606ccb7
fmv.d.x f16, x8
li x8, 0x24cffdf99d600654
fmv.d.x f17, x8
li x8, 0x82ed72b60be7185b
fmv.d.x f18, x8
li x8, 0x1dc89a84623043e9
fmv.d.x f19, x8
li x8, 0xd217a9eb5b1158cd
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x95027d76252afbe7
sd x10, 0(x9)
li x10, 0xa505247c32997115
sd x10, 8(x9)
li x10, 0x11a3ac4d6318e59c
sd x10, 16(x9)
li x10, 0x5819c213de5c8b0
sd x10, 24(x9)
li x10, 0x64b109bb3ced4539
sd x10, 32(x9)
li x10, 0xe843e0af2c7ea516
sd x10, 40(x9)
li x10, 0x56f90c6e97d67b7
sd x10, 48(x9)
li x10, 0x7ac9d760e9e1a7dc
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffa3
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x9
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffb7
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffe1
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x7ff0000000000000
fmv.d.x f13, x8
li x8, 0xffffffff7fc00000
fmv.d.x f14, x8
li x8, 0x95027d76cb3e81da
fmv.d.x f15, x8
li x8, 0xfff0000000000000
fmv.d.x f16, x8
li x8, 0xfffffffffffff
fmv.d.x f17, x8
li x8, 0xffffffff7fc00000
fmv.d.x f18, x8
li x8, 0x7ff8000000000000
fmv.d.x f19, x8
li x8, 0xffffffff00000001
fmv.d.x f20, x8
li x8, 0x1
li x9, 0x8fffffb1
li x10, 0x8fffffba
li x11, 0x0
li x12, 0x8fffffc3
li x13, 0x13
li x14, 0xffff
li x15, 0x13
li x16, 0x169
li x17, 0x7fffffffffffffed
li x18, 0x13
li x19, 0x13
li x20, 0xaaaaaaaaaaaaaaaa
fsqrt.s f19, f20, rup # Post data-sensitive cleanup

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
