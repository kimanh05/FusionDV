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
li x13, 0xf8404b9029e12b08
li x14, 0xb8e4e84887a73741
li x15, 0x68c2c7692ef3a2f6
li x16, 0x7e880378478a6dec
li x17, 0xdfd3a58947839584
li x18, 0xd68294c5c6ca1c55
li x19, 0x846643ce31d48285
li x20, 0xf7f777b13c7a1c70
li x8, 0x3b8ddb5b537b6b5
fmv.d.x f13, x8
li x8, 0xffd8dc7da16a22ec
fmv.d.x f14, x8
li x8, 0xff48f81eafcc8c5d
fmv.d.x f15, x8
li x8, 0xc525c94169f0e688
fmv.d.x f16, x8
li x8, 0xc34b7cad2f9cde62
fmv.d.x f17, x8
li x8, 0x8c8bd2cc8e02f224
fmv.d.x f18, x8
li x8, 0x802cb35e76cd355b
fmv.d.x f19, x8
li x8, 0x37d670a132af19a
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1ae2333c23bd3b8b
sd x10, 0(x9)
li x10, 0xb5817800011fc541
sd x10, 8(x9)
li x10, 0x8982379cc95687a5
sd x10, 16(x9)
li x10, 0xb0cd7acd80a8e46f
sd x10, 24(x9)
li x10, 0xbe2302b59ea76d4e
sd x10, 32(x9)
li x10, 0xb8ddf0d0565ed249
sd x10, 40(x9)
li x10, 0x2dbe5c9e468f5a1d
sd x10, 48(x9)
li x10, 0x2d3f11e843abe82f
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x23
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x1f
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x37
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffa8
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x23
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x56
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x2d
sb x9, 0(x8)
li x8, 0xffffffff00000000
fmv.d.x f13, x8
li x8, 0x7ff8000000000000
fmv.d.x f14, x8
li x8, 0x7ff0000000000001
fmv.d.x f15, x8
li x8, 0xc525c94169f0e688
fmv.d.x f16, x8
li x8, 0xc34b7cad2f9cde62
fmv.d.x f17, x8
li x8, 0x7ff8000000000000
fmv.d.x f18, x8
li x8, 0xffffffff23bd3b8b
fmv.d.x f19, x8
li x8, 0xffffffff7fc00000
fmv.d.x f20, x8
li x8, 0x7ff0000000000001
li x9, 0x8fffffb8
li x10, 0x8fffffb8
li x11, 0x8fffffc1
li x12, 0x0
li x13, 0xffffffffffffffff
li x14, 0x0
li x15, 0x10
li x16, 0x0
li x17, 0x0
li x18, 0x0
li x19, 0xffffffffffffffff
li x20, 0x8000000000000000
fdiv.s f18, f19, f15, rne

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
