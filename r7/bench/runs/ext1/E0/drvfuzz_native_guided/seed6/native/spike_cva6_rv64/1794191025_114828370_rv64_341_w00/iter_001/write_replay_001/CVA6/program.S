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
li x13, 0xd8a631482212de29
li x14, 0x1372303139c32bf3
li x15, 0x8268a903eda336ad
li x16, 0xe6d48054dc055dae
li x17, 0x69aa093165f65c2c
li x18, 0xdcd5116be1b9a897
li x19, 0xb30a1053af6353b9
li x20, 0x8983825220cc35a0
li x8, 0x4b57842765e49cab
fmv.d.x f13, x8
li x8, 0xafef68d5a8afe96a
fmv.d.x f14, x8
li x8, 0x365aa56ebc9d7846
fmv.d.x f15, x8
li x8, 0xf55995619bcf0aa3
fmv.d.x f16, x8
li x8, 0x25b719bdc20d434f
fmv.d.x f17, x8
li x8, 0xdbfe515a3b8ebadb
fmv.d.x f18, x8
li x8, 0x8f942b400dac6ebb
fmv.d.x f19, x8
li x8, 0xeb0bb22ae28f2580
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xc63e7a9631e9f27a
sd x10, 0(x9)
li x10, 0xacb542a80037b88d
sd x10, 8(x9)
li x10, 0xbb639d32515eeaae
sd x10, 16(x9)
li x10, 0x38d6fef3469bc509
sd x10, 24(x9)
li x10, 0xe54c15f2ceb63f77
sd x10, 32(x9)
li x10, 0xb43541bd7ee5bad8
sd x10, 40(x9)
li x10, 0x2f7b3464c2c7f530
sd x10, 48(x9)
li x10, 0xea4f7f974edf913
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x37
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffa8
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffae
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xe
sb x9, 0(x8)
li x8, 0x7ff8000000000000
fmv.d.x f13, x8
li x8, 0x7ff8000000000000
fmv.d.x f14, x8
li x8, 0x7fefffffffffffff
fmv.d.x f15, x8
li x8, 0xffffffff00000000
fmv.d.x f16, x8
li x8, 0x7ff8000000000000
fmv.d.x f17, x8
li x8, 0xffffffff41980000
fmv.d.x f18, x8
li x8, 0xffffffff4f000000
fmv.d.x f19, x8
li x8, 0x0
fmv.d.x f20, x8
li x8, 0x7fefffffffffffff
li x9, 0x8fffffde
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0x0
li x14, 0x13
li x15, 0x13
li x16, 0x13
li x17, 0x13
li x18, 0xff
li x19, 0x13
li x20, 0x0
fsqrt.s f17, f14, dyn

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
