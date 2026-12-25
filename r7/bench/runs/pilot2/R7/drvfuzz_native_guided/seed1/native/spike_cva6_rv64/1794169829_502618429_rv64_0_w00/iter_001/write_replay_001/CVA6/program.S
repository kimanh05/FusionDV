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
li x13, 0x11bdec6436a572f0
li x14, 0x56812a11032197db
li x15, 0x6686c2d35f55948
li x16, 0x5221e51bbb2572a8
li x17, 0x265e50f8bd1dc67c
li x18, 0xc345279d6d1640e9
li x19, 0x50c18e3a16b44f67
li x20, 0x4db5caa01444d409
li x8, 0x7c1d1914bbca2bfb
fmv.d.x f13, x8
li x8, 0x263a69da673b6195
fmv.d.x f14, x8
li x8, 0x9d040a2f9fafb37c
fmv.d.x f15, x8
li x8, 0x4979f326a7fecd71
fmv.d.x f16, x8
li x8, 0xf62b7e7afe2ad5ea
fmv.d.x f17, x8
li x8, 0x5f45d81c71e2092e
fmv.d.x f18, x8
li x8, 0xf8ce94f7f29bbcc5
fmv.d.x f19, x8
li x8, 0x67417398f2b9c2e2
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x92de08e07e25e20b
sd x10, 0(x9)
li x10, 0x60d95dba3b428149
sd x10, 8(x9)
li x10, 0x32f9b024619d8bc
sd x10, 16(x9)
li x10, 0x7ed4da4308e08959
sd x10, 24(x9)
li x10, 0x7cf12835b914f241
sd x10, 32(x9)
li x10, 0xbf5e0e7cb65d43dd
sd x10, 40(x9)
li x10, 0x2f833c77075f0880
sd x10, 48(x9)
li x10, 0x1914ea89004ae7c9
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x14
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffdd
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xe
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffbf
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x5f
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x14
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x19
sb x9, 0(x8)
li x8, 0x7ff8000000000000
fmv.d.x f13, x8
li x8, 0xffffffff7f800000
fmv.d.x f14, x8
li x8, 0xcf3bfab54bde55eb
fmv.d.x f15, x8
li x8, 0x4979f326a7fecd71
fmv.d.x f16, x8
li x8, 0x7ff0000000000001
fmv.d.x f17, x8
li x8, 0x7ff8000000000000
fmv.d.x f18, x8
li x8, 0xffffffffff800000
fmv.d.x f19, x8
li x8, 0xd82b1e52e5b9d794
fmv.d.x f20, x8
li x8, 0xcf3bfab54bde55eb
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0xffffffffffffffff
li x14, 0x56812a11032197db
li x15, 0x5555555555555537
li x16, 0x8000000000000000
li x17, 0x10
li x18, 0x7fffffff
li x19, 0x0
li x20, 0x4db5caa01444d409
fdiv.d f19, f20, f15, rup # Post data-sensitive cleanup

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
