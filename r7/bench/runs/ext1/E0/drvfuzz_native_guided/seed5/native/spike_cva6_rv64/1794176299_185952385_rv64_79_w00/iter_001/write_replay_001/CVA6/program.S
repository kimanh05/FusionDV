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
li x13, 0x53ad0c0c95d1d766
li x14, 0x219f8a21b50c9109
li x15, 0xd96c46494c6ed795
li x16, 0x28fd6aa62a9d0b94
li x17, 0x995304cfc00786f3
li x18, 0x8c309d709c2663dc
li x19, 0xc6fdbe1f42259fcd
li x20, 0x901b359e6e49637b
li x8, 0xed3111f42e217e84
fmv.d.x f13, x8
li x8, 0xe2d79fd4370182e5
fmv.d.x f14, x8
li x8, 0x41eec7a0b27cb6f0
fmv.d.x f15, x8
li x8, 0x85b0cc4c0145ad3a
fmv.d.x f16, x8
li x8, 0x3073a2463d398089
fmv.d.x f17, x8
li x8, 0xbaa3c6a43775efe
fmv.d.x f18, x8
li x8, 0xe2af4fb37ca46413
fmv.d.x f19, x8
li x8, 0xdfa9493cd270fdf5
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x11c5e0bfe779b9aa
sd x10, 0(x9)
li x10, 0x6f3c7ebdaa2172a7
sd x10, 8(x9)
li x10, 0xf0e5aac5e9fef070
sd x10, 16(x9)
li x10, 0x673bf44b66f08ab6
sd x10, 24(x9)
li x10, 0x5448a47634a8027e
sd x10, 32(x9)
li x10, 0xbf77b777c3527cbf
sd x10, 40(x9)
li x10, 0x35f28fa362120170
sd x10, 48(x9)
li x10, 0xc59ef57307b278e6
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffbf
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffff8a
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x66
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffa8
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x54
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffbf
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffb7
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffbf
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffa3
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x7ff0000000000001
fmv.d.x f13, x8
li x8, 0xe2d79fd4370182e5
fmv.d.x f14, x8
li x8, 0xffffffff7fc00000
fmv.d.x f15, x8
li x8, 0x85b0cc4c0145ad3a
fmv.d.x f16, x8
li x8, 0x7ff8000000000000
fmv.d.x f17, x8
li x8, 0xffffffff7f800001
fmv.d.x f18, x8
li x8, 0x41efffffffe00000
fmv.d.x f19, x8
li x8, 0x7ff0000000000001
fmv.d.x f20, x8
li x8, 0x7f800001
li x9, 0x8fffffb9
li x10, 0x0
li x11, 0x0
li x12, 0x8fffffba
li x13, 0xffffffff80000000
li x14, 0xffffffff80000010
li x15, 0x6f3c7ebdaa2172a7
li x16, 0x10
li x17, 0xf04fa62978ae54e5
li x18, 0x10
li x19, 0x10
li x20, 0x10
fsqrt.s f15, f17, rmm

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
