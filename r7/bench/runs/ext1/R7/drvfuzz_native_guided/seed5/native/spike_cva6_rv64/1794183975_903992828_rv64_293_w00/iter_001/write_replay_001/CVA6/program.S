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
li x13, 0x98ec076852b2038d
li x14, 0xc639b0a0c878f3cc
li x15, 0x187275763cb8745f
li x16, 0x50e88974ea449b81
li x17, 0xdbf9fd389454c0b4
li x18, 0xced02a812c50d60e
li x19, 0x3e033386cc977246
li x20, 0x7e58fffc79690ec2
li x8, 0xbd35b0ea88c2be8f
fmv.d.x f13, x8
li x8, 0x9b79b53213a6f664
fmv.d.x f14, x8
li x8, 0x8b4bd60289bc11c7
fmv.d.x f15, x8
li x8, 0x2705043c3dc8386c
fmv.d.x f16, x8
li x8, 0xad89aa1b0e379f2c
fmv.d.x f17, x8
li x8, 0xb9889970820fa9cd
fmv.d.x f18, x8
li x8, 0x11e63b8c92cd0ccb
fmv.d.x f19, x8
li x8, 0x196ba473f36a0eda
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xdc8ffaa5ca0ebb30
sd x10, 0(x9)
li x10, 0x9bd2b025f579a062
sd x10, 8(x9)
li x10, 0xb4836c2ac280166a
sd x10, 16(x9)
li x10, 0x533a99cd48882c06
sd x10, 24(x9)
li x10, 0xb08ea6f3311dc318
sd x10, 32(x9)
li x10, 0x383f68eda9a34222
sd x10, 40(x9)
li x10, 0xd43d6d30b4a0fa3b
sd x10, 48(x9)
li x10, 0x42d6061c16f556d2
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xe
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffa3
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x42
sb x9, 0(x8)
li x8, 0x7ff8000000000000
fmv.d.x f13, x8
li x8, 0x0
fmv.d.x f14, x8
li x8, 0x7ff0000000000001
fmv.d.x f15, x8
li x8, 0xffffffff7fc00000
fmv.d.x f16, x8
li x8, 0x86f9e65c3fdcec84
fmv.d.x f17, x8
li x8, 0xffffffff62dafae7
fmv.d.x f18, x8
li x8, 0xffffffff7fc00000
fmv.d.x f19, x8
li x8, 0x86f9e65c3fdcec84
fmv.d.x f20, x8
li x8, 0x86f9e65c3fdcec84
li x9, 0x8fffffc6
li x10, 0x0
li x11, 0x0
li x12, 0x8fffffc3
li x13, 0x0
li x14, 0x1
li x15, 0xffffffffffffffff
li x16, 0x11
li x17, 0x11
li x18, 0x11
li x19, 0x8000000000000000
li x20, 0x11
fdiv.s f16, f13, f17, dyn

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
