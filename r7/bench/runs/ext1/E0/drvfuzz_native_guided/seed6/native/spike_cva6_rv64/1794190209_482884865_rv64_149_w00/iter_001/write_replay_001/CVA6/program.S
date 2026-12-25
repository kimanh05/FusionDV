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
li x13, 0x53eba46fa9e0e2a3
li x14, 0xe1f7b590416486e4
li x15, 0xdb32aac1a8cc441f
li x16, 0xd62c52b5810aa996
li x17, 0xcae89a083292fd8a
li x18, 0xee4d8459bb3b0060
li x19, 0xcae621a628c818e1
li x20, 0xafe00443b0371831
li x8, 0xff9333c7d0da831d
fmv.d.x f13, x8
li x8, 0xdcf32474039ba5b9
fmv.d.x f14, x8
li x8, 0x2c831ddfc3d13c28
fmv.d.x f15, x8
li x8, 0x2948828621bf521f
fmv.d.x f16, x8
li x8, 0x151550aab9ae70a1
fmv.d.x f17, x8
li x8, 0xee84d2547043df28
fmv.d.x f18, x8
li x8, 0xb82c4709bd3dfc5
fmv.d.x f19, x8
li x8, 0x4a1709a1a865e5f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xd5b2ddac90533233
sd x10, 0(x9)
li x10, 0x27fc326bfdf60818
sd x10, 8(x9)
li x10, 0x4b4717af29ddc45
sd x10, 16(x9)
li x10, 0x63b32eb9ad491d14
sd x10, 24(x9)
li x10, 0x9da71ba46f26b26
sd x10, 32(x9)
li x10, 0xb1d2021cb9dbd6be
sd x10, 40(x9)
li x10, 0x429f53f7f713e388
sd x10, 48(x9)
li x10, 0xa296f483f73d6116
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x27
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x14
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffad
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x26
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x9
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0xffffffff7fc00000
fmv.d.x f13, x8
li x8, 0xffffffff7fc00000
fmv.d.x f14, x8
li x8, 0xffffffff8d31873d
fmv.d.x f15, x8
li x8, 0x95a65c7b3cc7b607
fmv.d.x f16, x8
li x8, 0xfd4552ef7568bbe7
fmv.d.x f17, x8
li x8, 0xffffffff00000000
fmv.d.x f18, x8
li x8, 0xffffffff8d31873d
fmv.d.x f19, x8
li x8, 0xffffffff5f6e4d84
fmv.d.x f20, x8
li x8, 0x95a65c7b3cc7b607
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0x3
li x14, 0x3
li x15, 0x0
li x16, 0x3
li x17, 0xcae89a083292fd8a
li x18, 0xee4d8459bb3b0060
li x19, 0x3
li x20, 0xafe00443b0371831
fdiv.d f19, f17, f16, dyn # Post data-sensitive cleanup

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
