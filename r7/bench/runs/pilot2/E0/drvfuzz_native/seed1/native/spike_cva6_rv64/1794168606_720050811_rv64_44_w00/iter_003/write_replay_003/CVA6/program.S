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
li x13, 0x62824113ac889864
li x14, 0x68b4ead47045cb8a
li x15, 0xd77bb85db3784e5e
li x16, 0x5eca421bc3e21fe0
li x17, 0xc3ff8dcb7f059bc1
li x18, 0x9399664ab4a0d5ec
li x19, 0x92f698de589a92ba
li x20, 0x323c1dd3b2925a51
li x8, 0x8cb7dfb88b58ee29
fmv.d.x f13, x8
li x8, 0x3716d3635cf60e75
fmv.d.x f14, x8
li x8, 0x1ea577b66e849188
fmv.d.x f15, x8
li x8, 0x691479a02fafc103
fmv.d.x f16, x8
li x8, 0xc91769249146e741
fmv.d.x f17, x8
li x8, 0x8006a6e56dd17416
fmv.d.x f18, x8
li x8, 0x9d22a35a40f05b9b
fmv.d.x f19, x8
li x8, 0x7987b46031295b5a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xdb71176d5c28a825
sd x10, 0(x9)
li x10, 0xe9fc0e3c0cc6623d
sd x10, 8(x9)
li x10, 0x28a41579b43ee491
sd x10, 16(x9)
li x10, 0x51a90687e5ba12eb
sd x10, 24(x9)
li x10, 0x865c7c97ec20ab26
sd x10, 32(x9)
li x10, 0x22280114e23f04f8
sd x10, 40(x9)
li x10, 0x6f4030f87c24b995
sd x10, 48(x9)
li x10, 0x27d1b386c610b45e
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffff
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
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x17
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xe
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffeb
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x26
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x14
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x27
sb x9, 0(x8)
li x8, 0xffffffff7fc00000
fmv.d.x f13, x8
li x8, 0xffffffff0ff9ca96
fmv.d.x f14, x8
li x8, 0xffffffff7f800001
fmv.d.x f15, x8
li x8, 0xffffffff00000001
fmv.d.x f16, x8
li x8, 0xffffffff7fc00000
fmv.d.x f17, x8
li x8, 0xffffffff268bc327
fmv.d.x f18, x8
li x8, 0x7ff0000000000001
fmv.d.x f19, x8
li x8, 0x7ff8000000000000
fmv.d.x f20, x8
li x8, 0xff9ca96
li x9, 0x8fffffb8
li x10, 0x8fffffdf
li x11, 0x8fffffad
li x12, 0x8fffffb6
li x13, 0x7fffffffffffffff
li x14, 0x11
li x15, 0x11
li x16, 0x11
li x17, 0x0
li x18, 0x1
li x19, 0x0
li x20, 0x0
fdiv.s f16, f18, f14, rne # Post data-sensitive cleanup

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
