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
li x13, 0xe7a90ff5aa3b375b
li x14, 0x7f0d3c82fc8b6ed5
li x15, 0x7dd3c57c252a2ff1
li x16, 0x7250bb67821b8202
li x17, 0xc22e01d4b249dc6e
li x18, 0x39bbf8928e7cdabe
li x19, 0xe704067ef6fa5cd0
li x20, 0x96ed779daec513d6
li x8, 0x8a34d8d96ceb4844
fmv.d.x f13, x8
li x8, 0xbfdcf69a0101407c
fmv.d.x f14, x8
li x8, 0x7412fc1f1366c947
fmv.d.x f15, x8
li x8, 0xbd27792317892e56
fmv.d.x f16, x8
li x8, 0xef341382720c92bd
fmv.d.x f17, x8
li x8, 0x46e85348bc0992bb
fmv.d.x f18, x8
li x8, 0x32e46e7573bb7d21
fmv.d.x f19, x8
li x8, 0x115eadd8a62129f4
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x4c8519cb72299d4
sd x10, 0(x9)
li x10, 0x607b0af38ffe0a23
sd x10, 8(x9)
li x10, 0xb9e590caa11e06fd
sd x10, 16(x9)
li x10, 0xa997b6660e72855e
sd x10, 24(x9)
li x10, 0xddd76a8ba73d9aef
sd x10, 32(x9)
li x10, 0x19ba4647d92143f8
sd x10, 40(x9)
li x10, 0xb74c154ddbd95795
sd x10, 48(x9)
li x10, 0xa9fc2d12abe836c
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x23
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x1e
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xe
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x66
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffff9a
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x57
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffb7
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xa
sb x9, 0(x8)
li x8, 0xffffffff7f7fffff
fmv.d.x f13, x8
li x8, 0xbfdcf69a0101407c
fmv.d.x f14, x8
li x8, 0xffffffff7fc00000
fmv.d.x f15, x8
li x8, 0x7ff0000000000001
fmv.d.x f16, x8
li x8, 0xffffffff7f800000
fmv.d.x f17, x8
li x8, 0x7ff8000000000000
fmv.d.x f18, x8
li x8, 0x32e46e7573bb7d21
fmv.d.x f19, x8
li x8, 0xffffffff00800000
fmv.d.x f20, x8
li x8, 0x800000
li x9, 0x0
li x10, 0x0
li x11, 0x8fffffa8
li x12, 0x0
li x13, 0x7fffffffffffffff
li x14, 0x10
li x15, 0x8000000000000001
li x16, 0x0
li x17, 0xffffffffffffffff
li x18, 0x0
li x19, 0x10
li x20, 0x11
csrrs x17, fflags, x0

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
