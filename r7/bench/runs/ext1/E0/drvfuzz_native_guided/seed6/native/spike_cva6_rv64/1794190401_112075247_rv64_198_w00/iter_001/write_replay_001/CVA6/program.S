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
li x13, 0x2e727beb71dbf800
li x14, 0x50d1f6771d6255fe
li x15, 0xa1388dfe8628b79b
li x16, 0xdc16dbd1379c37dc
li x17, 0xaf5b43c497911ebc
li x18, 0x8c9266b9de6d81a7
li x19, 0xd2e8522273ed84f2
li x20, 0x4fe411052f348de
li x8, 0x98e37e02c2d735ea
fmv.d.x f13, x8
li x8, 0x3a93eb1a7064438d
fmv.d.x f14, x8
li x8, 0x712d238314fd9bbb
fmv.d.x f15, x8
li x8, 0x2728ff3123816ecf
fmv.d.x f16, x8
li x8, 0x322a1e79d43175f6
fmv.d.x f17, x8
li x8, 0xcd793a7c27e920f6
fmv.d.x f18, x8
li x8, 0xc1e8ff5f4a537ad9
fmv.d.x f19, x8
li x8, 0x65591811057fd924
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb3b2de1dee5b53e9
sd x10, 0(x9)
li x10, 0xa8c553c567b9ffdb
sd x10, 8(x9)
li x10, 0x3694ca762b755671
sd x10, 16(x9)
li x10, 0x14309c42630bec78
sd x10, 24(x9)
li x10, 0xe57b735484c8c68f
sd x10, 32(x9)
li x10, 0x4c1aae20a316f425
sd x10, 40(x9)
li x10, 0x61914add5e7e1e0
sd x10, 48(x9)
li x10, 0xcb0c216a56ee7480
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x13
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
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffa8
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x36
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x14
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x54
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffa3
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffae
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffe1
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffad
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x14
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0xffffffff7fc00000
fmv.d.x f13, x8
li x8, 0x8000000000000000
fmv.d.x f14, x8
li x8, 0xffffffff5f6aaaab
fmv.d.x f15, x8
li x8, 0xffffffff5f6aaaab
fmv.d.x f16, x8
li x8, 0xf5a593c73481c3ad
fmv.d.x f17, x8
li x8, 0x0
fmv.d.x f18, x8
li x8, 0xe3d3ed3d447c062c
fmv.d.x f19, x8
li x8, 0x3ff0000000000000
fmv.d.x f20, x8
li x8, 0xe3d3ed3d447c062c
li x9, 0x8fffffb0
li x10, 0x0
li x11, 0x8fffffac
li x12, 0x8fffffb1
li x13, 0x13
li x14, 0x0
li x15, 0x13
li x16, 0xffffffffffffffff
li x17, 0xfffffffffffffe00
li x18, 0x0
li x19, 0x5555555555555555
li x20, 0xffffffffffffffff
fdiv.d f14, f17, f19, dyn # Post data-sensitive cleanup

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
