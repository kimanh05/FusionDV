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
li x13, 0xeba319e61bd551d4
li x14, 0x93ac7aadcf80e105
li x15, 0xc50381ddb8a7dc53
li x16, 0xf9a5769e5233ab25
li x17, 0x45c8738500f639b0
li x18, 0x9b92cca59eee70d1
li x19, 0xf0c8dddae9c8a150
li x20, 0xf6184ba62c9c2210
li x8, 0xdf973af14c97c6f7
fmv.d.x f13, x8
li x8, 0x50bfc7935585af35
fmv.d.x f14, x8
li x8, 0xef2a28225002cd9b
fmv.d.x f15, x8
li x8, 0x210e63977e1f70cc
fmv.d.x f16, x8
li x8, 0xa567ef4122eb59f0
fmv.d.x f17, x8
li x8, 0xf2caa9e42c79d734
fmv.d.x f18, x8
li x8, 0x1dc9907c77af8407
fmv.d.x f19, x8
li x8, 0xe712857b1fd0b66d
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xb0640a9b8b8e47e
sd x10, 0(x9)
li x10, 0xc8ad7b73a989c89d
sd x10, 8(x9)
li x10, 0xd403f6c994a5259f
sd x10, 16(x9)
li x10, 0xdd9de086c8ac22d
sd x10, 24(x9)
li x10, 0x577aee9a4ce4da84
sd x10, 32(x9)
li x10, 0xbf7981d0873b64d4
sd x10, 40(x9)
li x10, 0x710d79ed59aa6e1f
sd x10, 48(x9)
li x10, 0xda8abe69e595cee6
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffad
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffff8a
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffff9a
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x57
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffbf
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x1f
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x6e
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffff8a
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0xdf973af14c97c6f7
fmv.d.x f13, x8
li x8, 0x50bfc7935585af35
fmv.d.x f14, x8
li x8, 0xffffffff4f664ea4
fmv.d.x f15, x8
li x8, 0x210e63977e1f70cc
fmv.d.x f16, x8
li x8, 0xffffffff7fc00000
fmv.d.x f17, x8
li x8, 0x10000000000000
fmv.d.x f18, x8
li x8, 0x7fefffffffffffff
fmv.d.x f19, x8
li x8, 0x400fffffffffffff
fmv.d.x f20, x8
li x8, 0x10000000000000
li x9, 0x0
li x10, 0x8fffffc4
li x11, 0x8fffffd9
li x12, 0x0
li x13, 0x4000000000
li x14, 0x0
li x15, 0x0
li x16, 0x0
li x17, 0x1
li x18, 0x0
li x19, 0xf0c8dddae9c8a150
li x20, 0x1
fdiv.s f19, f13, f13, dyn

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
