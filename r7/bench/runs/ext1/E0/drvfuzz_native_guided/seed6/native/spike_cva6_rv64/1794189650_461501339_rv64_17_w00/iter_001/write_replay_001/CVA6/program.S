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
li x13, 0x5310337d317ef10b
li x14, 0x4dcb1ef1db706abe
li x15, 0xc04e4c38e016bf7d
li x16, 0x2ce5178a8ef33682
li x17, 0xd52c1fe64c03d382
li x18, 0x436c0a9df0266b63
li x19, 0x73357cd652884346
li x20, 0x6573c37f7af1e1bd
li x8, 0xa88e4e60f53e0a9e
fmv.d.x f13, x8
li x8, 0xbb2f9a39f0cdb521
fmv.d.x f14, x8
li x8, 0x247dc9b3d0150b7d
fmv.d.x f15, x8
li x8, 0xe17a66e525367c17
fmv.d.x f16, x8
li x8, 0x8c0ee966e8bee311
fmv.d.x f17, x8
li x8, 0x552b5a8d7ca0d681
fmv.d.x f18, x8
li x8, 0xc01a52cd48eb111e
fmv.d.x f19, x8
li x8, 0x63d7fc1877b46c9c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6bf71f8ba8f80546
sd x10, 0(x9)
li x10, 0xaa55847d3d875368
sd x10, 8(x9)
li x10, 0x77fcc81a90b53855
sd x10, 16(x9)
li x10, 0x50406bd9c77789a2
sd x10, 24(x9)
li x10, 0xdbe1685a0d8fee35
sd x10, 32(x9)
li x10, 0x8f24316c6bfe085e
sd x10, 40(x9)
li x10, 0x759ee9e4a2a17533
sd x10, 48(x9)
li x10, 0xa315f1878f231d3a
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffa8
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x1f
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffe1
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x23
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffa3
sb x9, 0(x8)
li x8, 0xffffffff7fc00000
fmv.d.x f13, x8
li x8, 0xffffffff00000001
fmv.d.x f14, x8
li x8, 0xd895d2c4c748734e
fmv.d.x f15, x8
li x8, 0xe17a66e525367c17
fmv.d.x f16, x8
li x8, 0xffffffff00000001
fmv.d.x f17, x8
li x8, 0xffffffff7f800001
fmv.d.x f18, x8
li x8, 0x7ff8000000000000
fmv.d.x f19, x8
li x8, 0xed0cde7365f67df8
fmv.d.x f20, x8
li x8, 0xd895d2c4c748734e
li x9, 0x8fffffd0
li x10, 0x8fffffc0
li x11, 0x0
li x12, 0x8fffffaa
li x13, 0x3
li x14, 0x3
li x15, 0x3
li x16, 0xa88e9c50ddc4a6c7
li x17, 0x3
li x18, 0x3
li x19, 0x3
li x20, 0xffffffffffffffff
fdiv.d f17, f20, f15, rdn # Post data-sensitive cleanup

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
