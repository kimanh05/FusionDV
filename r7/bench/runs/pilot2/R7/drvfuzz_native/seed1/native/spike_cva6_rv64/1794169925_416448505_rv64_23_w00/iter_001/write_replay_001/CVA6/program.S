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
li x13, 0x4f660da8d7277c30
li x14, 0x8f0b535f9f7d762e
li x15, 0x3c700b9a5d5b5c0a
li x16, 0xc0fd9d78366285b9
li x17, 0x9bef583a76e6365c
li x18, 0x1fc9cb2343a1ff0b
li x19, 0x399538fdacf8ffe4
li x20, 0x915620401dfa1067
li x8, 0xeacf0140450592ba
fmv.d.x f13, x8
li x8, 0xa67b22d881101cad
fmv.d.x f14, x8
li x8, 0x4f76fb6f4d154df2
fmv.d.x f15, x8
li x8, 0x12e8ff314acc2529
fmv.d.x f16, x8
li x8, 0x7e6f00074ca60158
fmv.d.x f17, x8
li x8, 0x76d23c514937faa7
fmv.d.x f18, x8
li x8, 0x3afc3288f00cb12d
fmv.d.x f19, x8
li x8, 0x9dd58ec3ad18c702
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3003419218563249
sd x10, 0(x9)
li x10, 0xa095e5dad016d250
sd x10, 8(x9)
li x10, 0x1a2beace55a08735
sd x10, 16(x9)
li x10, 0x85f9a16bdba79e16
sd x10, 24(x9)
li x10, 0xbcb805e9c1278890
sd x10, 32(x9)
li x10, 0x1acfbbb70d6ea6f8
sd x10, 40(x9)
li x10, 0x2972e30ebc6cfb12
sd x10, 48(x9)
li x10, 0x8abe5d714b554775
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x27
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffc1
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x6e
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffb7
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xfffffffffffffffb
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xe
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x29
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffff8a
sb x9, 0(x8)
li x8, 0xffffffff7fc00000
fmv.d.x f13, x8
li x8, 0x0
fmv.d.x f14, x8
li x8, 0x4f76fb6f4d154df2
fmv.d.x f15, x8
li x8, 0x12e8ff314acc2529
fmv.d.x f16, x8
li x8, 0xffffffffdf000000
fmv.d.x f17, x8
li x8, 0xffffffff5eaaaaaa
fmv.d.x f18, x8
li x8, 0xffffffffdf000000
fmv.d.x f19, x8
li x8, 0x9dd58ec3ad18c702
fmv.d.x f20, x8
li x8, 0x8fffffca
li x9, 0x8fffffb5
li x10, 0x0
li x11, 0x8fffffc6
li x12, 0x0
li x13, 0x11
li x14, 0x11
li x15, 0x0
li x16, 0x7fffffff
li x17, 0x11
li x18, 0x11
li x19, 0x8000000000000000
li x20, 0x11
fdiv.s f20, f17, f20, rup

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
