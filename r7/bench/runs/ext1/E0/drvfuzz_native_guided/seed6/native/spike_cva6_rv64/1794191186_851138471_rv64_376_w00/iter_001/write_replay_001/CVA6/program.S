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
li x13, 0x8c6066a0b0fdc559
li x14, 0xd8dfd2c97b0932cc
li x15, 0x6193669f281b49b4
li x16, 0xcccd359e6648c156
li x17, 0xfbfbf2ea30cdb227
li x18, 0x230f97f1dda75972
li x19, 0x87ee0eaf4b6bb63
li x20, 0x1ecb383aa66cee93
li x8, 0x8e16b1d4f3b2a6e1
fmv.d.x f13, x8
li x8, 0x17640ee6d56281cc
fmv.d.x f14, x8
li x8, 0x2f544e8e80f31bc7
fmv.d.x f15, x8
li x8, 0x954865f72ff81338
fmv.d.x f16, x8
li x8, 0xdb7ff79fae765805
fmv.d.x f17, x8
li x8, 0xb598f3037659d02a
fmv.d.x f18, x8
li x8, 0x3b04b5efa70d4efd
fmv.d.x f19, x8
li x8, 0xc451fe04b61aeeb2
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x808c08c8a8cc9ab1
sd x10, 0(x9)
li x10, 0x85db3da0556bc67e
sd x10, 8(x9)
li x10, 0x672c6c9665275f98
sd x10, 16(x9)
li x10, 0x2d79485976ac679a
sd x10, 24(x9)
li x10, 0xff70673855db1a1b
sd x10, 32(x9)
li x10, 0x86f24920299cfe1f
sd x10, 40(x9)
li x10, 0x8a38d9c098c8aeb0
sd x10, 48(x9)
li x10, 0x98e46a2d1f2bf63d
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
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x5f
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x27
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x65
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffff9a
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x1f
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x29
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffae
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffff8a
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x1f
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0xffffffff00000000
fmv.d.x f13, x8
li x8, 0xffffffff7f7fffff
fmv.d.x f14, x8
li x8, 0xfff0000000000000
fmv.d.x f15, x8
li x8, 0xffffffff7f7fffff
fmv.d.x f16, x8
li x8, 0xffffffff00000001
fmv.d.x f17, x8
li x8, 0xffffffff00000000
fmv.d.x f18, x8
li x8, 0xffffffffff800000
fmv.d.x f19, x8
li x8, 0x1
fmv.d.x f20, x8
li x8, 0x1
li x9, 0x8fffffb1
li x10, 0x8fffffa8
li x11, 0x8fffffae
li x12, 0x8fffffdd
li x13, 0xfffffffffffec000
li x14, 0x8000000000000000
li x15, 0x0
li x16, 0x0
li x17, 0x8000000000000000
li x18, 0x5555555555555555
li x19, 0x17
li x20, 0x0
fdiv.s f14, f18, f20, rtz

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
