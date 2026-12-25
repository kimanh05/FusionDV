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
li x13, 0xf287f4262a88c965
li x14, 0xb05095ba34cb8f3c
li x15, 0xcd0eb8e306bc1fb9
li x16, 0xc311f0b06f69ed22
li x17, 0xf1a7875378dd36a3
li x18, 0x8529396d3ab6883c
li x19, 0x12f42485a8ad7c96
li x20, 0x5a356878e8a0e5a2
li x8, 0x4ddcd7a0bf2c0095
fmv.d.x f13, x8
li x8, 0xe6f483129b372012
fmv.d.x f14, x8
li x8, 0x3ec707bc5c1b0b20
fmv.d.x f15, x8
li x8, 0xb66d1d974a9a78cc
fmv.d.x f16, x8
li x8, 0x80a7a1af86100c63
fmv.d.x f17, x8
li x8, 0x60f4d06d5e310054
fmv.d.x f18, x8
li x8, 0xd2707d026562aa61
fmv.d.x f19, x8
li x8, 0x855609944b088222
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x9bcdd307cdba4067
sd x10, 0(x9)
li x10, 0x5881c4ba4689f3e
sd x10, 8(x9)
li x10, 0x9fa0228a41529448
sd x10, 16(x9)
li x10, 0x6d3f4a589d38322a
sd x10, 24(x9)
li x10, 0xaded172a8cff1c9e
sd x10, 32(x9)
li x10, 0x8e434330ac13604f
sd x10, 40(x9)
li x10, 0x13e98442cbe8f637
sd x10, 48(x9)
li x10, 0x8f1b7e8c78522dad
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x17
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffad
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x37
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffad
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x7ff8000000000000
fmv.d.x f13, x8
li x8, 0xffffffff80000000
fmv.d.x f14, x8
li x8, 0xffffffff00000000
fmv.d.x f15, x8
li x8, 0xffffffff39465eb8
fmv.d.x f16, x8
li x8, 0xffffffff00000000
fmv.d.x f17, x8
li x8, 0x7ff0000000000000
fmv.d.x f18, x8
li x8, 0x0
fmv.d.x f19, x8
li x8, 0xffffffffd515fbd6
fmv.d.x f20, x8
li x8, 0xd515fbd6
li x9, 0x8fffffcc
li x10, 0x0
li x11, 0x8fffffa9
li x12, 0x8fffffc5
li x13, 0xffffffffffffffef
li x14, 0x55555550
li x15, 0x0
li x16, 0x8000000000000000
li x17, 0xf
li x18, 0x1fa
li x19, 0x10
li x20, 0x10
fdiv.s f20, f16, f20, rup # Post data-sensitive cleanup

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
