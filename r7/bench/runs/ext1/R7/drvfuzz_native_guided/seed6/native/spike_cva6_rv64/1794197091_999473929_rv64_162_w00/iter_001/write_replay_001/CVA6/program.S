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
li x13, 0xf92f0aee92df69e
li x14, 0xec0bd8e500221f74
li x15, 0x4bb4237a5585937a
li x16, 0x179f726cbf7ee012
li x17, 0xeb6728547c03c023
li x18, 0xdfe39b72f4eb8e96
li x19, 0xac3b47c293285abe
li x20, 0x1b7becce9170558c
li x8, 0xd17f0d58127f40c0
fmv.d.x f13, x8
li x8, 0x48bdf3cbb0be94bb
fmv.d.x f14, x8
li x8, 0xdd89ea357b3a9222
fmv.d.x f15, x8
li x8, 0x126e763b53284501
fmv.d.x f16, x8
li x8, 0xad2bda575524117d
fmv.d.x f17, x8
li x8, 0xe822fdad4d8b7832
fmv.d.x f18, x8
li x8, 0xdb2f3706d3ea3707
fmv.d.x f19, x8
li x8, 0x186e715cab54b44
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xcdf3afd3284d8b4
sd x10, 0(x9)
li x10, 0xb4098896832ecc6a
sd x10, 8(x9)
li x10, 0x85ccc726c58e0da7
sd x10, 16(x9)
li x10, 0x8155e21f5a427aff
sd x10, 24(x9)
li x10, 0x2f72cff323fcc63b
sd x10, 32(x9)
li x10, 0xf18ab4f92df8c9c9
sd x10, 40(x9)
li x10, 0x2cd405a44546fbaf
sd x10, 48(x9)
li x10, 0x9527c3cbd926fe45
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x26
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x1f
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x23
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffff8a
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x26
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x27
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x7ff8000000000000
fmv.d.x f13, x8
li x8, 0x7ff8000000000000
fmv.d.x f14, x8
li x8, 0xfff8000000000000
fmv.d.x f15, x8
li x8, 0xffffffff7f800001
fmv.d.x f16, x8
li x8, 0x7ff0000000000001
fmv.d.x f17, x8
li x8, 0x7ff8000000000000
fmv.d.x f18, x8
li x8, 0xffffffff00000000
fmv.d.x f19, x8
li x8, 0xffffffff7fc00000
fmv.d.x f20, x8
li x8, 0x7ff8000000000000
li x9, 0x8fffffb9
li x10, 0x8fffffc7
li x11, 0x8fffffb8
li x12, 0x8fffffbf
li x13, 0x8000000000000000
li x14, 0x65000000
li x15, 0x0
li x16, 0x11
li x17, 0x11
li x18, 0x7ee
li x19, 0x32800000
li x20, 0x8000000000000000
fsqrt.s f19, f14, dyn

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
