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
li x13, 0x65d10dc348d70e75
li x14, 0xeeb290cc9b7eb03d
li x15, 0x3e39a7c02cdda800
li x16, 0x66778dfff1c0ddf
li x17, 0xf6499b69400e1122
li x18, 0x26887f2bde3091bd
li x19, 0xf7bfd3f48f22b67c
li x20, 0xe2e83672adb5bbac
li x8, 0x7576cd3da33904b5
fmv.d.x f13, x8
li x8, 0xeab250f6241c6e27
fmv.d.x f14, x8
li x8, 0x961a5049e1786603
fmv.d.x f15, x8
li x8, 0x47af3dd6be2fd53f
fmv.d.x f16, x8
li x8, 0x8d5cacfd6fcde98e
fmv.d.x f17, x8
li x8, 0xc263286a3914dda1
fmv.d.x f18, x8
li x8, 0xb3397b5740902e88
fmv.d.x f19, x8
li x8, 0xd34122c979362ab1
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x6af8e81d21fe41be
sd x10, 0(x9)
li x10, 0x9a93c175c63a9fb2
sd x10, 8(x9)
li x10, 0xb7ff7ed0f3c906b2
sd x10, 16(x9)
li x10, 0x433c8f3e7b213077
sd x10, 24(x9)
li x10, 0x4e68cd24ec382b0d
sd x10, 32(x9)
li x10, 0x9b05424c8c00b3a6
sd x10, 40(x9)
li x10, 0xeb38ededd1022a63
sd x10, 48(x9)
li x10, 0x209c0261857f8649
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffc1
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffff9a
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffb7
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffeb
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x20
sb x9, 0(x8)
li x8, 0x7576cd3da33904b5
fmv.d.x f13, x8
li x8, 0xffffffff21fe41be
fmv.d.x f14, x8
li x8, 0x961a5049e1786603
fmv.d.x f15, x8
li x8, 0x47af3dd6be2fd53f
fmv.d.x f16, x8
li x8, 0x8d5cacfd6fcde98e
fmv.d.x f17, x8
li x8, 0xc263286a3914dda1
fmv.d.x f18, x8
li x8, 0xb3397b5740902e88
fmv.d.x f19, x8
li x8, 0xd34122c979362ab1
fmv.d.x f20, x8
li x8, 0x7fc00000
li x9, 0x0
li x10, 0x8fffffb3
li x11, 0x0
li x12, 0x0
li x13, 0x0
li x14, 0x10
li x15, 0x10
li x16, 0x66778dfff1c0ddf
li x17, 0x456c2bc486b7f9fc
li x18, 0xf
li x19, 0xf7bfd3f48f22b67c
li x20, 0xfffffffff22b67c0
fdiv.d f16, f13, f19, rtz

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
