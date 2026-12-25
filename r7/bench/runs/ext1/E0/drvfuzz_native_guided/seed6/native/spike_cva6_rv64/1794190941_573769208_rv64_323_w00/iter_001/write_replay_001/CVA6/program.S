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
li x13, 0x3d1a69457e46ad50
li x14, 0x87de53baa4b7819e
li x15, 0x717a42f183f8a9a
li x16, 0x84b37efb3d08dbf5
li x17, 0x8d64e808272ea297
li x18, 0x90341402dadd736d
li x19, 0xcfdcf1cbcc82e729
li x20, 0xb01b550b77415125
li x8, 0x51ebbd8dbaf0bd81
fmv.d.x f13, x8
li x8, 0xa9918931c761906b
fmv.d.x f14, x8
li x8, 0x289b67e8af1acda9
fmv.d.x f15, x8
li x8, 0x58992488154cc4e9
fmv.d.x f16, x8
li x8, 0xcc6dcff545f8b158
fmv.d.x f17, x8
li x8, 0x1859d02583d40945
fmv.d.x f18, x8
li x8, 0xdd4d39b8df023516
fmv.d.x f19, x8
li x8, 0x3b9c3d3386d0d9bf
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc25aa5fdb3262813
sd x10, 0(x9)
li x10, 0x2afad94a5fe3c398
sd x10, 8(x9)
li x10, 0xca93f3c68c54aa4d
sd x10, 16(x9)
li x10, 0x753a56bc3182f9d9
sd x10, 24(x9)
li x10, 0xbfe84e4de0098aa1
sd x10, 32(x9)
li x10, 0x8f68cd6d02f3a52b
sd x10, 40(x9)
li x10, 0xc95308b83edcdbbf
sd x10, 48(x9)
li x10, 0x572384f9baee6aa8
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x26
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x5f
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x54
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffbf
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffa8
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x23
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x57
sb x9, 0(x8)
li x8, 0x1
fmv.d.x f13, x8
li x8, 0x7ff0000000000001
fmv.d.x f14, x8
li x8, 0x7ff0000000000001
fmv.d.x f15, x8
li x8, 0x58992488154cc4e9
fmv.d.x f16, x8
li x8, 0xffffffff7f800001
fmv.d.x f17, x8
li x8, 0xffffffff00000000
fmv.d.x f18, x8
li x8, 0xffffffff00000000
fmv.d.x f19, x8
li x8, 0x7fffffff00000000
fmv.d.x f20, x8
li x8, 0x7f800001
li x9, 0x8fffffb6
li x10, 0x8fffffb4
li x11, 0x0
li x12, 0x8fffffad
li x13, 0x3
li x14, 0x87de53baa4b7819e
li x15, 0xffffffff80000000
li x16, 0x13
li x17, 0x3
li x18, 0x3
li x19, 0x0
li x20, 0x3
fsqrt.s f14, f15, dyn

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
