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
li x13, 0x45323b27eecf87fc
li x14, 0xf92a8e73386b977e
li x15, 0x1b5db4cf301f21c
li x16, 0x18e079038b0fb0b9
li x17, 0xb88d3daa3ff5f33b
li x18, 0xb0ebde0ca60bb091
li x19, 0xf8ab3b0867bb540f
li x20, 0xfa43011718a2a106
li x8, 0x64f8f1b6e40f98d
fmv.d.x f13, x8
li x8, 0xdfcd787e1f614e1d
fmv.d.x f14, x8
li x8, 0xf14d2d6ad42a1fd7
fmv.d.x f15, x8
li x8, 0xc69ba9de534e8bb5
fmv.d.x f16, x8
li x8, 0x70e61c5be2890927
fmv.d.x f17, x8
li x8, 0x8febf6b633d56d32
fmv.d.x f18, x8
li x8, 0x50f06eacccc89daa
fmv.d.x f19, x8
li x8, 0x87cfb3cbf553f946
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2b7f81f498ca6a79
sd x10, 0(x9)
li x10, 0xaf9426fbd2dec48c
sd x10, 8(x9)
li x10, 0x28e9a4dba6c88213
sd x10, 16(x9)
li x10, 0x9585fdf7a983925c
sd x10, 24(x9)
li x10, 0x4b92fb9dccb2b260
sd x10, 32(x9)
li x10, 0xf2dc3df182e7710d
sd x10, 40(x9)
li x10, 0x6a8d87d810fed68f
sd x10, 48(x9)
li x10, 0x92d3203cb2af19d2
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x26
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0xffffffff7fc00000
fmv.d.x f13, x8
li x8, 0xdfcd787e1f614e1d
fmv.d.x f14, x8
li x8, 0xffffffff7fc00000
fmv.d.x f15, x8
li x8, 0xffffffff7fc00000
fmv.d.x f16, x8
li x8, 0x8000000000000000
fmv.d.x f17, x8
li x8, 0x7ff8000000000000
fmv.d.x f18, x8
li x8, 0xffffffff00000000
fmv.d.x f19, x8
li x8, 0x7ff0000000000001
fmv.d.x f20, x8
li x8, 0x7fc00000
li x9, 0x8fffffa9
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0xff55555555555555
li x14, 0xaaaaaaaaaaaaaa84
li x15, 0x0
li x16, 0x0
li x17, 0x14
li x18, 0xffffffffffffffff
li x19, 0x0
li x20, 0x7fffffff
csrrs x19, fflags, x0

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
