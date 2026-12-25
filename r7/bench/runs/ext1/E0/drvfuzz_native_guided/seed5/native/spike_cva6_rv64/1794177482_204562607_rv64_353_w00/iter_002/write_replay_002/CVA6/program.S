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
li x13, 0x1b47bbc66be5bc4c
li x14, 0xa677e9759b2521d3
li x15, 0x33d36f0e143a034e
li x16, 0xdfeda6b8a61fe0c4
li x17, 0xbb386909e527fbf4
li x18, 0xc2916dcafcdad042
li x19, 0xb39bba9f9c2be56e
li x20, 0x52abea8777df566a
li x8, 0xe5f4bd74f74e72cb
fmv.d.x f13, x8
li x8, 0x910b9d14313389b5
fmv.d.x f14, x8
li x8, 0x9b19720e4cd667ea
fmv.d.x f15, x8
li x8, 0xc1f7a586871987b9
fmv.d.x f16, x8
li x8, 0x57a9ad6f63d0cd1d
fmv.d.x f17, x8
li x8, 0xd31819016942ac11
fmv.d.x f18, x8
li x8, 0xae0812e773db23cb
fmv.d.x f19, x8
li x8, 0x27adea689d79cf09
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x52a6dea78612724f
sd x10, 0(x9)
li x10, 0x568795df3caff6ea
sd x10, 8(x9)
li x10, 0x9ce5038491f3b893
sd x10, 16(x9)
li x10, 0x4bcae285aa7a6d6f
sd x10, 24(x9)
li x10, 0xa44a48c2efab4f15
sd x10, 32(x9)
li x10, 0x65af8378126961e9
sd x10, 40(x9)
li x10, 0xfe884687ac5ecee
sd x10, 48(x9)
li x10, 0xe2472587a84f83ab
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffe5
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x65
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xf
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffa8
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0xffffffff79e2dcd6
fmv.d.x f13, x8
li x8, 0x910b9d14313389b5
fmv.d.x f14, x8
li x8, 0x7ff8000000000000
fmv.d.x f15, x8
li x8, 0xffffffff7fc00000
fmv.d.x f16, x8
li x8, 0xffffffffa0a90773
fmv.d.x f17, x8
li x8, 0x7ff0000000000001
fmv.d.x f18, x8
li x8, 0xffffffffceac0000
fmv.d.x f19, x8
li x8, 0x7ff0000000000001
fmv.d.x f20, x8
li x8, 0xa0a90773
li x9, 0x8fffffd5
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0x2a000000
li x14, 0xffffffff80000000
li x15, 0x0
li x16, 0xffffffff80000000
li x17, 0x1
li x18, 0x10
li x19, 0x0
li x20, 0x0
fdiv.s f13, f13, f17, dyn # Post data-sensitive cleanup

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
