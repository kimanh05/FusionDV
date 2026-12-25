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
li x13, 0x48e485e5a4fffa7e
li x14, 0xe6843ec71ee76133
li x15, 0x8ab2bdb7e38a1484
li x16, 0x966a12e617ee7494
li x17, 0x33e44aa34501dfd6
li x18, 0xe3cb1e95a357c5c2
li x19, 0xb8707fc24bf0a9e9
li x20, 0xf8d8e193948bb107
li x8, 0xe2a17c4947233124
fmv.d.x f13, x8
li x8, 0xacbefa232db2ab76
fmv.d.x f14, x8
li x8, 0xe7887b20994d18c6
fmv.d.x f15, x8
li x8, 0xce2065b9391c0136
fmv.d.x f16, x8
li x8, 0x15414803e7bf8384
fmv.d.x f17, x8
li x8, 0x740387b9cc60c7bd
fmv.d.x f18, x8
li x8, 0xa8b5ccf9b47d7284
fmv.d.x f19, x8
li x8, 0xf66212b887b3717f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x44247c0038253253
sd x10, 0(x9)
li x10, 0x6758d25566a66313
sd x10, 8(x9)
li x10, 0xebdad5f1d10332e9
sd x10, 16(x9)
li x10, 0xc9bac3814891cc7
sd x10, 24(x9)
li x10, 0x20a9f86804f27f4a
sd x10, 32(x9)
li x10, 0xe60c7b93aa46bc7c
sd x10, 40(x9)
li x10, 0x1470acf034b32d3c
sd x10, 48(x9)
li x10, 0xd62e2cd907c431b7
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x66
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffeb
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x14
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x14
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffb7
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0xffffffff4c080000
fmv.d.x f13, x8
li x8, 0xffffffff7fc00000
fmv.d.x f14, x8
li x8, 0xffffffff80000000
fmv.d.x f15, x8
li x8, 0x8000000000000000
fmv.d.x f16, x8
li x8, 0xaf81dc91d773672e
fmv.d.x f17, x8
li x8, 0xffffffff0c9bac38
fmv.d.x f18, x8
li x8, 0xcbbfddbc5d020c0a
fmv.d.x f19, x8
li x8, 0xfffffffffffff
fmv.d.x f20, x8
li x8, 0xcbbfddbc5d020c0a
li x9, 0x8fffffc6
li x10, 0x8fffffd0
li x11, 0x8fffffc4
li x12, 0x8fffffac
li x13, 0xffffffffffffffff
li x14, 0x1
li x15, 0x11
li x16, 0x11
li x17, 0x11
li x18, 0x1e
li x19, 0x2200000
li x20, 0x11
fdiv.s f17, f18, f17, rdn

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
