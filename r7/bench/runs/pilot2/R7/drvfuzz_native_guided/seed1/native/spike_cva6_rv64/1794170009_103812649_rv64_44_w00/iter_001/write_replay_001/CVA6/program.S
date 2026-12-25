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
li x13, 0x33942af18e7e53f1
li x14, 0x47cb137ea9737b20
li x15, 0xcf43e5857d672554
li x16, 0xbc0402d2fa62c2c5
li x17, 0x8f09324e715ec1c5
li x18, 0xbb3d41fb5ab7ca88
li x19, 0xeae13198ed7831c3
li x20, 0x196e662843071f37
li x8, 0x7be916854cdb07b7
fmv.d.x f13, x8
li x8, 0x53daf7bd125d414c
fmv.d.x f14, x8
li x8, 0xd9a45279de89c5c
fmv.d.x f15, x8
li x8, 0x379156d1cc410551
fmv.d.x f16, x8
li x8, 0xa1c4e136b07a898a
fmv.d.x f17, x8
li x8, 0x5b2345d42b78787a
fmv.d.x f18, x8
li x8, 0x50728c7a966f3402
fmv.d.x f19, x8
li x8, 0xb23a34a47818bb25
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x2cc98b7debb09c17
sd x10, 0(x9)
li x10, 0x21e08b96edc2473d
sd x10, 8(x9)
li x10, 0x2466a2289bd3363d
sd x10, 16(x9)
li x10, 0x7b95540ba5a78155
sd x10, 24(x9)
li x10, 0xcae3da8530990cf1
sd x10, 32(x9)
li x10, 0x2b7f82ed9c2c2d99
sd x10, 40(x9)
li x10, 0x38b35a412ebc45da
sd x10, 48(x9)
li x10, 0xc763fc9f42e23ff4
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x10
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
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x36
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x66
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x54
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x7be916854cdb07b7
fmv.d.x f13, x8
li x8, 0xffffffff80000000
fmv.d.x f14, x8
li x8, 0xfff0000000000000
fmv.d.x f15, x8
li x8, 0x7ff8000000000000
fmv.d.x f16, x8
li x8, 0xfff0000000000000
fmv.d.x f17, x8
li x8, 0x7ff0000000000001
fmv.d.x f18, x8
li x8, 0x7ff0000000000001
fmv.d.x f19, x8
li x8, 0xfffffffffffff
fmv.d.x f20, x8
li x8, 0xfff0000000000000
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x8fffffce
li x13, 0x4000000000000000
li x14, 0x11
li x15, 0x11
li x16, 0x7fffffffffffffff
li x17, 0x7fffffff
li x18, 0x11
li x19, 0x11
li x20, 0x0
fdiv.s f20, f19, f18, dyn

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
