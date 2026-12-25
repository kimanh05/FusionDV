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
li x13, 0xbb82f2b154ffd634
li x14, 0xa2ed8e030f4ccc32
li x15, 0x29dc95887faaa394
li x16, 0xcd897e654f7500b7
li x17, 0x8bfeb8341095f8f6
li x18, 0xb00d9a18352c39c3
li x19, 0x3e12ca823f77ad4d
li x20, 0xeb139398fd864fca
li x8, 0xde1f3984855b2c77
fmv.d.x f13, x8
li x8, 0x26ca53e533a260b
fmv.d.x f14, x8
li x8, 0xb41b5367b7f29de
fmv.d.x f15, x8
li x8, 0x9774ae1ea054c47e
fmv.d.x f16, x8
li x8, 0xa7129a36827967a1
fmv.d.x f17, x8
li x8, 0xe360b899267b94c7
fmv.d.x f18, x8
li x8, 0x473ab827ada86e81
fmv.d.x f19, x8
li x8, 0xd42fe46f8b1965dd
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x7b04fee5ebd6199f
sd x10, 0(x9)
li x10, 0x3428abdab9263da6
sd x10, 8(x9)
li x10, 0x69b30a6cd6b1d5d0
sd x10, 16(x9)
li x10, 0xb5ba229279e2bc79
sd x10, 24(x9)
li x10, 0x67cd9b2b0a0c5684
sd x10, 32(x9)
li x10, 0xc155f266d01085fd
sd x10, 40(x9)
li x10, 0x5e1bcad31ab6c452
sd x10, 48(x9)
li x10, 0x4f18ed0670ab057a
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffeb
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x26
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x66
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffc1
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x7ff8000000000000
fmv.d.x f13, x8
li x8, 0xffffffff7fc00000
fmv.d.x f14, x8
li x8, 0x9d8b368a436c8ca0
fmv.d.x f15, x8
li x8, 0x926605a855d963fb
fmv.d.x f16, x8
li x8, 0x7ff0000000000001
fmv.d.x f17, x8
li x8, 0xe360b899267b94c7
fmv.d.x f18, x8
li x8, 0xffffffff7fc00000
fmv.d.x f19, x8
li x8, 0xd42fe46f8b1965dd
fmv.d.x f20, x8
li x8, 0x926605a855d963fb
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0x11
li x14, 0xffffffffffffffff
li x15, 0x11
li x16, 0x11
li x17, 0xbb82f2b154ffd625
li x18, 0x11
li x19, 0x3e12ca823f77ad4d
li x20, 0x0
fdiv.d f19, f15, f16, rup # Post data-sensitive cleanup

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
