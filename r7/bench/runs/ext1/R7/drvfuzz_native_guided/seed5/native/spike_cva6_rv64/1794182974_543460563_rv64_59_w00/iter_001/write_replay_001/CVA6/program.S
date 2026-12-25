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
li x13, 0x7d438cd8135c2146
li x14, 0xca0428e3b315f057
li x15, 0x78a509d8ac98a579
li x16, 0x8f5625dffff07e8c
li x17, 0xef7df0384309471
li x18, 0x8d549b243ba62ec5
li x19, 0x7d2ff9fdb861571
li x20, 0xda5e7426074e5535
li x8, 0x121ca5ea38372e96
fmv.d.x f13, x8
li x8, 0x3f7bcda4fa730a00
fmv.d.x f14, x8
li x8, 0x7a98226f7fa73f9c
fmv.d.x f15, x8
li x8, 0x6af48b3831972c95
fmv.d.x f16, x8
li x8, 0xca523fd229f3526a
fmv.d.x f17, x8
li x8, 0x2f324bed88ed196f
fmv.d.x f18, x8
li x8, 0x47511c1ed3c12b9b
fmv.d.x f19, x8
li x8, 0xb0a1ecf87490bc35
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1265549bd96ac37
sd x10, 0(x9)
li x10, 0x18d8ad9d595a3a41
sd x10, 8(x9)
li x10, 0x9e30466bc91e3e8
sd x10, 16(x9)
li x10, 0x6022be6738a78c19
sd x10, 24(x9)
li x10, 0xab9da5d9e7ba221e
sd x10, 32(x9)
li x10, 0x4739c9625c58a31c
sd x10, 40(x9)
li x10, 0xd3881bfa3ef7fcbc
sd x10, 48(x9)
li x10, 0xa9c23bb81fd66e09
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x17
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
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffad
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x66
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x9
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x1e
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffa3
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x9
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x6e
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x1f
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x7ff8000000000000
fmv.d.x f13, x8
li x8, 0x800fffffffffffff
fmv.d.x f14, x8
li x8, 0x7ff0000000000001
fmv.d.x f15, x8
li x8, 0xfff0000000000001
fmv.d.x f16, x8
li x8, 0xfffffffffffff
fmv.d.x f17, x8
li x8, 0xfff0000000000000
fmv.d.x f18, x8
li x8, 0x1
fmv.d.x f19, x8
li x8, 0xffffffff7fc00000
fmv.d.x f20, x8
li x8, 0x7ff0000000000001
li x9, 0x8fffffb9
li x10, 0x8fffffd6
li x11, 0x8fffffd5
li x12, 0x0
li x13, 0x5555555555555554
li x14, 0x17
li x15, 0x5555555555555555
li x16, 0x5555555555555b73
li x17, 0xffffffffa4000000
li x18, 0x17
li x19, 0x17
li x20, 0x17
fcvt.s.d f13, f18, dyn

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
