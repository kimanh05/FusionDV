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
li x13, 0xcbfb7d0136b8900b
li x14, 0x5ff05eb73be52e15
li x15, 0x61240df50a9225fd
li x16, 0x1b42732db7d71c3b
li x17, 0xbdb6619aaa929654
li x18, 0xff861492454f892e
li x19, 0xde2a7ce824e8ca20
li x20, 0xc2a234716080bff
li x8, 0x8c1c2ba38423b995
fmv.d.x f13, x8
li x8, 0x8959ba8b7bf9780a
fmv.d.x f14, x8
li x8, 0xb70f9ad2545ad21e
fmv.d.x f15, x8
li x8, 0x1f3d0f6a7c0b318d
fmv.d.x f16, x8
li x8, 0x71f7d8234035aa09
fmv.d.x f17, x8
li x8, 0x4f96069bf164ecb9
fmv.d.x f18, x8
li x8, 0xcd68cbf449fe45ea
fmv.d.x f19, x8
li x8, 0xf0bcea97efa66460
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3fd658d728ec365a
sd x10, 0(x9)
li x10, 0xfa660721470e2b51
sd x10, 8(x9)
li x10, 0xf1af6ab858a2ffcf
sd x10, 16(x9)
li x10, 0x7b1838699165daa4
sd x10, 24(x9)
li x10, 0x8966c7e68665d86f
sd x10, 32(x9)
li x10, 0x6c85fd80b172a08a
sd x10, 40(x9)
li x10, 0x2966893b6dfdf0ea
sd x10, 48(x9)
li x10, 0xe722408fe36a3b00
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x36
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xe
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x66
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xfffffffffffffffa
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x65
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x65
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x66
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffff8a
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x66
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x29
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0xfffffffffffff
fmv.d.x f13, x8
li x8, 0x8959ba8b7bf9780a
fmv.d.x f14, x8
li x8, 0xffffffffda30db5f
fmv.d.x f15, x8
li x8, 0x1f3d0f6a7c0b318d
fmv.d.x f16, x8
li x8, 0x7ff0000000000001
fmv.d.x f17, x8
li x8, 0x7ff8000000000000
fmv.d.x f18, x8
li x8, 0xcd68cbf449fe45ea
fmv.d.x f19, x8
li x8, 0xffffffffa66bc0d1
fmv.d.x f20, x8
li x8, 0xa66bc0d1
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0xaaaaaaaaaa000001
li x14, 0x0
li x15, 0xffffffffc9476def
li x16, 0xffffffff80000000
li x17, 0xffffffff80000000
li x18, 0x36b8900b
li x19, 0x10
li x20, 0xc2a234716080bff
fdiv.s f20, f15, f20, rup # Post data-sensitive cleanup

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
