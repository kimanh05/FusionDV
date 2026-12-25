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
li x13, 0x610bd5a4ac024913
li x14, 0x68c74000ef1aca1b
li x15, 0x71ec8d6dcd995f4e
li x16, 0x46b1b5a07a061830
li x17, 0x4d71b027ab31f575
li x18, 0x32e936fc2c755960
li x19, 0xb9688ea7946616b4
li x20, 0x22ebb4b965aabcab
li x8, 0x230e4d04e40b2854
fmv.d.x f13, x8
li x8, 0x6bdd9f54673e9b4b
fmv.d.x f14, x8
li x8, 0xc7891e69034492cc
fmv.d.x f15, x8
li x8, 0x14d0777a18154719
fmv.d.x f16, x8
li x8, 0xf1b09623ec6daf01
fmv.d.x f17, x8
li x8, 0x11c0c608c0555a01
fmv.d.x f18, x8
li x8, 0x4d8c7d6a89685bd
fmv.d.x f19, x8
li x8, 0xe6efb8f117fcb0f8
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1c13679e40d084b1
sd x10, 0(x9)
li x10, 0x970330f338887b3b
sd x10, 8(x9)
li x10, 0x105276aeb4f57911
sd x10, 16(x9)
li x10, 0xcbcd36416d7a6422
sd x10, 24(x9)
li x10, 0x9faa2d218b1b10e2
sd x10, 32(x9)
li x10, 0xe5a9ebd4ddc37388
sd x10, 40(x9)
li x10, 0xa5baf8e2a4fc7e0d
sd x10, 48(x9)
li x10, 0x8545ff8c7ab2a6f9
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffae
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x36
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffeb
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8c2925c997230b82
fmv.d.x f13, x8
li x8, 0x6bdd9f54673e9b4b
fmv.d.x f14, x8
li x8, 0xc7891e69034492cc
fmv.d.x f15, x8
li x8, 0x14d0777a18154719
fmv.d.x f16, x8
li x8, 0xf1b09623ec6daf01
fmv.d.x f17, x8
li x8, 0x7ff8000000000000
fmv.d.x f18, x8
li x8, 0xffffffff7fc00000
fmv.d.x f19, x8
li x8, 0xdcbdecfcaa6d67
fmv.d.x f20, x8
li x8, 0xdcbdecfcaa6d67
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0x11
li x14, 0x0
li x15, 0xcbcd3641
li x16, 0x3000000000000000
li x17, 0xffffffffffffffeb
li x18, 0xffffffffdca7252f
li x19, 0x11
li x20, 0xffffffffffffffff
fdiv.d f18, f13, f20, dyn # Post data-sensitive cleanup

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
