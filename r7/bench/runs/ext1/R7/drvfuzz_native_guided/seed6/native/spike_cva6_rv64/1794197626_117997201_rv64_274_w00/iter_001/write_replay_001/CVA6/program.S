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
li x13, 0xb42fbf435056fc6b
li x14, 0xe7c235e17f27701d
li x15, 0x8d2f66b0f031df66
li x16, 0x3f99d731b89d9a63
li x17, 0x2a25b77521ce7b2
li x18, 0x75ad2a444a01699c
li x19, 0xcf61a8b5c03b8c0d
li x20, 0x9511f2398e79ba04
li x8, 0x8aca4081c8ac1a6f
fmv.d.x f13, x8
li x8, 0x696ca305cad713da
fmv.d.x f14, x8
li x8, 0x867e1e798708ff00
fmv.d.x f15, x8
li x8, 0xc845b15bf0800bc
fmv.d.x f16, x8
li x8, 0x8b49b0efda4dc0a2
fmv.d.x f17, x8
li x8, 0x1cd98f74988e8533
fmv.d.x f18, x8
li x8, 0x76e9c5b5d531fe86
fmv.d.x f19, x8
li x8, 0xdc21794fc7941d69
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe81ec51d30723d9e
sd x10, 0(x9)
li x10, 0xe94c15536f7dbaef
sd x10, 8(x9)
li x10, 0x76e42d99d6f118
sd x10, 16(x9)
li x10, 0xad5aa9a97b862b4
sd x10, 24(x9)
li x10, 0x5a9750992af85294
sd x10, 32(x9)
li x10, 0xa080f97d7c775da5
sd x10, 40(x9)
li x10, 0xe79fb6698d84e709
sd x10, 48(x9)
li x10, 0xff71c0baa5e095ea
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x1e
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffff9a
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x17
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x7ff8000000000000
fmv.d.x f13, x8
li x8, 0xffffffff80000000
fmv.d.x f14, x8
li x8, 0xffffffff7fc00000
fmv.d.x f15, x8
li x8, 0x7ff0000000000001
fmv.d.x f16, x8
li x8, 0xffffffff7fc00000
fmv.d.x f17, x8
li x8, 0xffffffff7fc00000
fmv.d.x f18, x8
li x8, 0xffffffff00000001
fmv.d.x f19, x8
li x8, 0xffffffff00000000
fmv.d.x f20, x8
li x8, 0x0
li x9, 0x0
li x10, 0x8fffffb0
li x11, 0x8fffffba
li x12, 0x8fffffbe
li x13, 0x17
li x14, 0x16
li x15, 0x0
li x16, 0x2
li x17, 0x1
li x18, 0x16
li x19, 0x17
li x20, 0x17
fdiv.s f20, f16, f14, dyn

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
