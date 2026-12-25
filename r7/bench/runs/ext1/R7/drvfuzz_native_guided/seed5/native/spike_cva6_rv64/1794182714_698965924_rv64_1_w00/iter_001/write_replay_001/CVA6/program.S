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
li x13, 0xa48782ce934bddd8
li x14, 0x83d69bb74d3ae0f0
li x15, 0x80e03ec7008558ff
li x16, 0x5130439648f557ea
li x17, 0x36b665eeb60117cc
li x18, 0xebe2cbc84f168ea9
li x19, 0x5da750cb5d1b5196
li x20, 0x5f576081433b03c7
li x8, 0xe5566cec7b5fb158
fmv.d.x f13, x8
li x8, 0x4ceaed235e5da702
fmv.d.x f14, x8
li x8, 0xe6e7aea7939dfd66
fmv.d.x f15, x8
li x8, 0xe1d635e668781e8c
fmv.d.x f16, x8
li x8, 0x940ce6e4ed82f76d
fmv.d.x f17, x8
li x8, 0x937207c873c8e0f4
fmv.d.x f18, x8
li x8, 0x21813aecd46ce0ef
fmv.d.x f19, x8
li x8, 0xf5a5bc7aa411fad7
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x93bbb88eaffed559
sd x10, 0(x9)
li x10, 0x2af9829796b5e2ae
sd x10, 8(x9)
li x10, 0xc5c0196a36fc6420
sd x10, 16(x9)
li x10, 0x6a800161a5ab2982
sd x10, 24(x9)
li x10, 0xacafaae31209d95d
sd x10, 32(x9)
li x10, 0x6a253efe0bdc274
sd x10, 40(x9)
li x10, 0xacb0d976195c8fc7
sd x10, 48(x9)
li x10, 0x4af683b01d1d97ea
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffae
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x36
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x29
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x9
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x4a
sb x9, 0(x8)
li x8, 0xe5566cec7b5fb158
fmv.d.x f13, x8
li x8, 0x4ceaed235e5da702
fmv.d.x f14, x8
li x8, 0xffefffffffffffff
fmv.d.x f15, x8
li x8, 0xe1d635e668781e8c
fmv.d.x f16, x8
li x8, 0x940ce6e4ed82f76d
fmv.d.x f17, x8
li x8, 0x937207c873c8e0f4
fmv.d.x f18, x8
li x8, 0x7ff8000000000000
fmv.d.x f19, x8
li x8, 0xffffffff7fc00000
fmv.d.x f20, x8
li x8, 0x7f800001
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x8fffffb8
li x13, 0x5
li x14, 0x0
li x15, 0xffffffff93bbb88e
li x16, 0x7f0
li x17, 0x3
li x18, 0x0
li x19, 0x0
li x20, 0x0
fdiv.s f18, f17, f19, rmm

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
