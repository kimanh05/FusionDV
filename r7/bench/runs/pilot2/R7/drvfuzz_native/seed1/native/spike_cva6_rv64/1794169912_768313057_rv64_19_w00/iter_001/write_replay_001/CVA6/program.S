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
li x13, 0xb2f229c96b88455f
li x14, 0x171b5628e422f85a
li x15, 0x5e0c4360a7edb80d
li x16, 0xda144ef9ae19e4af
li x17, 0xd4ebd79233ab97c
li x18, 0xadc10cdf44b790c8
li x19, 0x69e5772b7aa66720
li x20, 0xe33ec355cc0b5af1
li x8, 0xf6d85be883cbf813
fmv.d.x f13, x8
li x8, 0xd8f4975071fd8a01
fmv.d.x f14, x8
li x8, 0x4d79127ae2c6744f
fmv.d.x f15, x8
li x8, 0x6f2f5a4d42820e6e
fmv.d.x f16, x8
li x8, 0xc23c3b24487b127d
fmv.d.x f17, x8
li x8, 0x82ed1951a2603133
fmv.d.x f18, x8
li x8, 0x5eff6d9b7bbdc76d
fmv.d.x f19, x8
li x8, 0x82fd8e570c0a56f6
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf0a25d7cb808e128
sd x10, 0(x9)
li x10, 0x9554d2a29945d1f1
sd x10, 8(x9)
li x10, 0x9743125a2fbe167b
sd x10, 16(x9)
li x10, 0x24af427e616ad128
sd x10, 24(x9)
li x10, 0x1b4abfab9ddbbd9
sd x10, 32(x9)
li x10, 0x54b3d40ba8e6eb6a
sd x10, 40(x9)
li x10, 0x97c9d9c4cd72e3f5
sd x10, 48(x9)
li x10, 0x51ed3b3246609398
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffe1
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x54
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffeb
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffa8
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x54
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x51
sb x9, 0(x8)
li x8, 0xf6d85be883cbf813
fmv.d.x f13, x8
li x8, 0xffffffff7fc00000
fmv.d.x f14, x8
li x8, 0x4d79127ae2c6744f
fmv.d.x f15, x8
li x8, 0xfffffffffffff
fmv.d.x f16, x8
li x8, 0xc23c3b24487b127d
fmv.d.x f17, x8
li x8, 0xffffffff5d54ebd8
fmv.d.x f18, x8
li x8, 0xfffffffffffff
fmv.d.x f19, x8
li x8, 0x1
fmv.d.x f20, x8
li x8, 0x1
li x9, 0x0
li x10, 0x0
li x11, 0x8fffffc9
li x12, 0x0
li x13, 0x11
li x14, 0x1
li x15, 0x5e0c4360a7edb801
li x16, 0xffffffffffffffff
li x17, 0x13
li x18, 0x11
li x19, 0x3
li x20, 0x1
fdiv.s f16, f13, f13, dyn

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
