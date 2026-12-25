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
li x13, 0x8a09a4984778af31
li x14, 0x13af458db7de9349
li x15, 0xdc0f809328b829fd
li x16, 0x5cb0d558adda4f57
li x17, 0x48c00b02ce8cf912
li x18, 0x550e03a2c4bcd94e
li x19, 0xaabb5027c7a18ab2
li x20, 0xbc41bb79b32427b7
li x8, 0xaa4eb34ec3c5700f
fmv.d.x f13, x8
li x8, 0x72def37237611adf
fmv.d.x f14, x8
li x8, 0x482402916e95a16c
fmv.d.x f15, x8
li x8, 0xef6f7988c70d9e5d
fmv.d.x f16, x8
li x8, 0xf0873dfd35d8bbde
fmv.d.x f17, x8
li x8, 0x3aa67d019e4ce5d2
fmv.d.x f18, x8
li x8, 0x17d05c1732fa332d
fmv.d.x f19, x8
li x8, 0xe82558172f3152f9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xf13b6244b27ce033
sd x10, 0(x9)
li x10, 0xd42728de29ac1093
sd x10, 8(x9)
li x10, 0xc2ae036e4803e230
sd x10, 16(x9)
li x10, 0x64970ded9376b81a
sd x10, 24(x9)
li x10, 0xb07ce80d1cda5ded
sd x10, 32(x9)
li x10, 0x44ad4af522c6e6e6
sd x10, 40(x9)
li x10, 0xff3cdaa184d752f4
sd x10, 48(x9)
li x10, 0x3068b4c7ad334a5a
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x29
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x27
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x6e
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffae
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffad
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffad
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x30
sb x9, 0(x8)
li x8, 0xaa4eb34ec3c5700f
fmv.d.x f13, x8
li x8, 0xffffffffff7fffff
fmv.d.x f14, x8
li x8, 0xffffffff7fc00000
fmv.d.x f15, x8
li x8, 0xbd978912f14f651a
fmv.d.x f16, x8
li x8, 0xf0873dfd35d8bbde
fmv.d.x f17, x8
li x8, 0xef91402623309c06
fmv.d.x f18, x8
li x8, 0xffffffff4e22e0a8
fmv.d.x f19, x8
li x8, 0xffffffff7fc00000
fmv.d.x f20, x8
li x8, 0xef91402623309c06
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0xd762ef
li x14, 0x5555555555555555
li x15, 0xffffffffaaaaaaac
li x16, 0x5
li x17, 0x35d8bbde
li x18, 0x5
li x19, 0xffffffffffffffff
li x20, 0x0
fdiv.d f17, f16, f18, dyn # Post data-sensitive cleanup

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
