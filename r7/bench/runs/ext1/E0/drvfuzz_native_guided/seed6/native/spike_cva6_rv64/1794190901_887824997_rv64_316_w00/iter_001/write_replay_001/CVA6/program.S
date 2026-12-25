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
li x13, 0xba286fa8426b9b1b
li x14, 0x3f95f09c2f09682e
li x15, 0xd8474bc5751cf89d
li x16, 0xf5bd295a29819067
li x17, 0x44132e1b6a99697f
li x18, 0xf0cdd2d303756378
li x19, 0x3d441c71bfc43af1
li x20, 0x68d8c18529858a94
li x8, 0x5b61e0a4d57a246f
fmv.d.x f13, x8
li x8, 0xbd2431a8a627301e
fmv.d.x f14, x8
li x8, 0xf80519e07ecbb744
fmv.d.x f15, x8
li x8, 0x4b7bce95ddde270
fmv.d.x f16, x8
li x8, 0x66f6d4685c3f3564
fmv.d.x f17, x8
li x8, 0x3c7dd0c5d0bd04c2
fmv.d.x f18, x8
li x8, 0x8a3c18e88e04c570
fmv.d.x f19, x8
li x8, 0xd47a498bcfba0229
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x49dec28e71c5c523
sd x10, 0(x9)
li x10, 0xd5011da7eef0a8aa
sd x10, 8(x9)
li x10, 0x87018e329f9e4988
sd x10, 16(x9)
li x10, 0xab52e95c7f92be1d
sd x10, 24(x9)
li x10, 0x4002b2c6319e8e37
sd x10, 32(x9)
li x10, 0xccce3fd79fe1850
sd x10, 40(x9)
li x10, 0x709a300449b97be8
sd x10, 48(x9)
li x10, 0x6aa9f31d8ee223b2
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x23
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffa8
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x37
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffff9a
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x23
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x6a
sb x9, 0(x8)
li x8, 0xffffffff7fc00000
fmv.d.x f13, x8
li x8, 0xfffffffffffff
fmv.d.x f14, x8
li x8, 0x1
fmv.d.x f15, x8
li x8, 0x4b7bce95ddde270
fmv.d.x f16, x8
li x8, 0xfffffffffffff
fmv.d.x f17, x8
li x8, 0xffffffff7fc00000
fmv.d.x f18, x8
li x8, 0xffffffff7fc00000
fmv.d.x f19, x8
li x8, 0xffffffff5f70cdd3
fmv.d.x f20, x8
li x8, 0x7fc00000
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x8fffffbc
li x13, 0x3f95f09c2f09682f
li x14, 0x13
li x15, 0x0
li x16, 0xfffff80000000000
li x17, 0xffffffffffffffff
li x18, 0x13
li x19, 0x3
li x20, 0x13
fsqrt.s f18, f15, rtz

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
