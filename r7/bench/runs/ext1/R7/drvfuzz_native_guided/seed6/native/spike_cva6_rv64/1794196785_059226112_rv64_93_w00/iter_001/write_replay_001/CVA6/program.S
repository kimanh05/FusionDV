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
li x13, 0xeed657cd494fc0b0
li x14, 0xb22d9ed31892eb6
li x15, 0x80c876dfec9d3620
li x16, 0x5412fd8839ff7aa2
li x17, 0x572651a27ab824ab
li x18, 0xaaae79aea4b683e0
li x19, 0x6f7238bbe42bc5a5
li x20, 0xcbc022e251cc78de
li x8, 0xd0cb4b7b26e71781
fmv.d.x f13, x8
li x8, 0x7e1f04e9d15aee7d
fmv.d.x f14, x8
li x8, 0x821f29fce369767e
fmv.d.x f15, x8
li x8, 0x3508b1b2a2585f51
fmv.d.x f16, x8
li x8, 0x35f84a4cd916c259
fmv.d.x f17, x8
li x8, 0x11280ab2dce24383
fmv.d.x f18, x8
li x8, 0x723e36af8674f3c0
fmv.d.x f19, x8
li x8, 0x53b6b4f563a5df02
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x5f59f5f21292250b
sd x10, 0(x9)
li x10, 0xae55ef2fb5893e5c
sd x10, 8(x9)
li x10, 0xca6a0223b493b2a6
sd x10, 16(x9)
li x10, 0x35a81ab8420181e6
sd x10, 24(x9)
li x10, 0x5fd11bbaec419ae7
sd x10, 32(x9)
li x10, 0x4b696fc6f98a3fb6
sd x10, 40(x9)
li x10, 0xdec3ccb0646552a8
sd x10, 48(x9)
li x10, 0x8daeea15aee2a930
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x5f
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffae
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x23
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffa8
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffff9a
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x5f
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffff8a
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffa8
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x65
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffae
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffae
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0xffffffff00000000
fmv.d.x f13, x8
li x8, 0x0
fmv.d.x f14, x8
li x8, 0x7ff8000000000000
fmv.d.x f15, x8
li x8, 0x7ff8000000000000
fmv.d.x f16, x8
li x8, 0x7ff8000000000000
fmv.d.x f17, x8
li x8, 0x11280ab2dce24383
fmv.d.x f18, x8
li x8, 0xffffffff7fc00000
fmv.d.x f19, x8
li x8, 0x7ff8000000000000
fmv.d.x f20, x8
li x8, 0x7ff8000000000000
li x9, 0x8fffffd5
li x10, 0x0
li x11, 0x8fffffb4
li x12, 0x8fffffcb
li x13, 0x0
li x14, 0x7fffffffffffffff
li x15, 0xaaaaaaaaaaaaaaaa
li x16, 0x13
li x17, 0x0
li x18, 0xfffffffffffffe00
li x19, 0x13
li x20, 0x13
fsqrt.s f13, f15, dyn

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
