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
li x13, 0x13bbe8a0df43582a
li x14, 0x37212bc86e09ed8f
li x15, 0x9e1fc65fe79c7106
li x16, 0xac5261cd4f42e7ba
li x17, 0xb854451108f631cc
li x18, 0x493da89d74306f99
li x19, 0xb6993de6788e4873
li x20, 0x5f67ae8c8b44a2ac
li x8, 0x22e5702f4177e460
fmv.d.x f13, x8
li x8, 0x3d9fce4cdf8d83bf
fmv.d.x f14, x8
li x8, 0xcfd342f3c624e160
fmv.d.x f15, x8
li x8, 0xe7a9ede171da93ef
fmv.d.x f16, x8
li x8, 0xdb0d850b050f2475
fmv.d.x f17, x8
li x8, 0x94e8debaff089ddc
fmv.d.x f18, x8
li x8, 0x9871fa9e0bccaf54
fmv.d.x f19, x8
li x8, 0xbe8b9b6432c9c46
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3a397ded8d4e2ecf
sd x10, 0(x9)
li x10, 0xb3e06fbc6fd9baec
sd x10, 8(x9)
li x10, 0xc6c177cb7ed45041
sd x10, 16(x9)
li x10, 0x7d5326f54304f52a
sd x10, 24(x9)
li x10, 0x880ddb4389fbef3b
sd x10, 32(x9)
li x10, 0x26342e5b88340d39
sd x10, 40(x9)
li x10, 0xf00bc33d5a35c730
sd x10, 48(x9)
li x10, 0x28ac455010ab3907
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x0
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
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffc1
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x26
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x5b
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x26
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8000000000000000
fmv.d.x f13, x8
li x8, 0x1e60000000000000
fmv.d.x f14, x8
li x8, 0x7ff0000000000001
fmv.d.x f15, x8
li x8, 0x8000000000000000
fmv.d.x f16, x8
li x8, 0xffffffff41880000
fmv.d.x f17, x8
li x8, 0xffffffff7fc00000
fmv.d.x f18, x8
li x8, 0x9871fa9e0bccaf54
fmv.d.x f19, x8
li x8, 0x1
fmv.d.x f20, x8
li x8, 0x1
li x9, 0x8fffffb7
li x10, 0x8fffffb6
li x11, 0x8fffffe0
li x12, 0x0
li x13, 0x5555555555555555
li x14, 0x200
li x15, 0x11
li x16, 0xffffffffffffffff
li x17, 0xffffffffffffffff
li x18, 0x0
li x19, 0x11
li x20, 0xffffffff80000000
fsqrt.s f13, f14, rmm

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
