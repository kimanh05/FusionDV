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
li x13, 0x6d3ce58401fdba64
li x14, 0x5d01fe9b8f92dff6
li x15, 0x4ba95506f0cb1e23
li x16, 0xf4043e40b52e9b98
li x17, 0xe60c90807d5cede0
li x18, 0x4ed934e3bdf322e7
li x19, 0xbb12f6db93d060c3
li x20, 0x30ede11e4af27ecd
li x8, 0x9fb2de193c530e5c
fmv.d.x f13, x8
li x8, 0xa2692aed614cf464
fmv.d.x f14, x8
li x8, 0x5641800144092e56
fmv.d.x f15, x8
li x8, 0x4a4d1fe78f5aa333
fmv.d.x f16, x8
li x8, 0x4738c20bc76b3a2e
fmv.d.x f17, x8
li x8, 0x5af0811c4b8fee58
fmv.d.x f18, x8
li x8, 0x65492b63cb1eed2c
fmv.d.x f19, x8
li x8, 0x98a4f667840c3523
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xebd58ed39e637c21
sd x10, 0(x9)
li x10, 0x827cc1550b12b09c
sd x10, 8(x9)
li x10, 0x6b1d07589960b408
sd x10, 16(x9)
li x10, 0xe0ecb58edfeb4fcf
sd x10, 24(x9)
li x10, 0x4fdc3506877a0d15
sd x10, 32(x9)
li x10, 0x7e680c5da12df03b
sd x10, 40(x9)
li x10, 0x287634eb4a148b29
sd x10, 48(x9)
li x10, 0xd068429ee9639908
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffeb
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffc1
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffeb
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x29
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x14
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffeb
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0x9fb2de193c530e5c
fmv.d.x f13, x8
li x8, 0xa2692aed614cf464
fmv.d.x f14, x8
li x8, 0xffffffff7fc00000
fmv.d.x f15, x8
li x8, 0x6c93792b291b16a1
fmv.d.x f16, x8
li x8, 0x4738c20bc76b3a2e
fmv.d.x f17, x8
li x8, 0x7ff8000000000000
fmv.d.x f18, x8
li x8, 0x65492b63cb1eed2c
fmv.d.x f19, x8
li x8, 0x7ff8000000000000
fmv.d.x f20, x8
li x8, 0x7ff8000000000000
li x9, 0x8fffffac
li x10, 0x0
li x11, 0x8fffffae
li x12, 0x8fffffd0
li x13, 0x8000000000000000
li x14, 0x7ffffffffffffe00
li x15, 0x1
li x16, 0x200
li x17, 0xffffffff80000000
li x18, 0xffffffffffffffff
li x19, 0x0
li x20, 0x0
fsqrt.d f18, f16, rdn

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
