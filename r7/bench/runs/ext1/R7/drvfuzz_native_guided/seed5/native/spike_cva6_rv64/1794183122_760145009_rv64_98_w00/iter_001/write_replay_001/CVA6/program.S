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
li x13, 0x1b5811a9b5bdad3c
li x14, 0xaaff03295cc037c8
li x15, 0xc773498b1723262
li x16, 0x585ed473f7a32013
li x17, 0x293aa8c56f3837d
li x18, 0xf5b8d7586802d271
li x19, 0xb7326e937754f698
li x20, 0xa0390029e67724a2
li x8, 0x26a3dc61bb71b764
fmv.d.x f13, x8
li x8, 0xcd844d040dbb8a40
fmv.d.x f14, x8
li x8, 0x58b3e1a467a87037
fmv.d.x f15, x8
li x8, 0x6ba337818408b8ee
fmv.d.x f16, x8
li x8, 0x2d7ac3066e10d077
fmv.d.x f17, x8
li x8, 0xbc4e3f0916574fa1
fmv.d.x f18, x8
li x8, 0x3249bb8417132937
fmv.d.x f19, x8
li x8, 0xf5bf3383b730de6e
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xe4044e84ad733dc9
sd x10, 0(x9)
li x10, 0x56cc4d3f3d0a7deb
sd x10, 8(x9)
li x10, 0x3de909af76fb676
sd x10, 16(x9)
li x10, 0x121d30d5d1a1f54c
sd x10, 24(x9)
li x10, 0x4bc23b3cd4129b61
sd x10, 32(x9)
li x10, 0xff97f3106376089f
sd x10, 40(x9)
li x10, 0xf1a188149bd7c45a
sd x10, 48(x9)
li x10, 0xae882752ece42129
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffad
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffeb
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffff9a
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x14
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x29
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x27
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffae
sb x9, 0(x8)
li x8, 0xffffffff202f9eba
fmv.d.x f13, x8
li x8, 0xfffffffffffff
fmv.d.x f14, x8
li x8, 0x8000000000000000
fmv.d.x f15, x8
li x8, 0xffffffff7fc00000
fmv.d.x f16, x8
li x8, 0x0
fmv.d.x f17, x8
li x8, 0xffffffff7fc00000
fmv.d.x f18, x8
li x8, 0xffffffff25ed41fe
fmv.d.x f19, x8
li x8, 0x8000000000000000
fmv.d.x f20, x8
li x8, 0x8000000000000000
li x9, 0x8fffffe0
li x10, 0x0
li x11, 0x8fffffaa
li x12, 0x0
li x13, 0x0
li x14, 0x0
li x15, 0x15
li x16, 0x15
li x17, 0xe4044e84ad733dc9
li x18, 0x15
li x19, 0x1
li x20, 0x200
fsqrt.s f19, f17, rdn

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
