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
li x13, 0x89d39520fdd46ad4
li x14, 0x240fb03490736c05
li x15, 0x6b1a35f049d8959
li x16, 0x88d7442131143c68
li x17, 0x4acff9c4bad1bfa6
li x18, 0xc38914aed5a07d03
li x19, 0x60a41eb0319c6738
li x20, 0x7f5bc1d093dbd8e6
li x8, 0xca7e1d154c939afd
fmv.d.x f13, x8
li x8, 0xf4d7ece4c3c1db03
fmv.d.x f14, x8
li x8, 0x414fe274e4dfb50c
fmv.d.x f15, x8
li x8, 0xa6d9498bf09a5ba7
fmv.d.x f16, x8
li x8, 0x18b096f8d8d0ccfa
fmv.d.x f17, x8
li x8, 0x8bdd5d7e26a42ba7
fmv.d.x f18, x8
li x8, 0x4ba3e107666f2979
fmv.d.x f19, x8
li x8, 0xa706ab3ddc3a097f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x71244614bcc850f1
sd x10, 0(x9)
li x10, 0x5589f24831a0b7af
sd x10, 8(x9)
li x10, 0xe74f984266efd37d
sd x10, 16(x9)
li x10, 0xff4bf8a0b5d8ee84
sd x10, 24(x9)
li x10, 0xd42d2419873cd9
sd x10, 32(x9)
li x10, 0x142fe681b3d1498b
sd x10, 40(x9)
li x10, 0x8c11d254a2cb348b
sd x10, 48(x9)
li x10, 0x4d8e3f420c0b9a2b
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x14
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x71
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffb7
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x66
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffd8
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x4b
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffb3
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x14
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x54
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffff9a
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x4d
sb x9, 0(x8)
li x8, 0xca7e1d154c939afd
fmv.d.x f13, x8
li x8, 0xffffffff7fc00000
fmv.d.x f14, x8
li x8, 0x414fe274e4dfb50c
fmv.d.x f15, x8
li x8, 0x19380b099ed6a4eb
fmv.d.x f16, x8
li x8, 0x7ff0000000000001
fmv.d.x f17, x8
li x8, 0x8bdd5d7e26a42ba7
fmv.d.x f18, x8
li x8, 0xc45b2b7f88691c30
fmv.d.x f19, x8
li x8, 0xa706ab3ddc3a097f
fmv.d.x f20, x8
li x8, 0xc45b2b7f88691c30
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0x89d39520fdd46ad4
li x14, 0x7fffffff
li x15, 0x793e5ca0fb6276a8
li x16, 0x88d7442131143c68
li x17, 0x1
li x18, 0x7ff0000000000001
li x19, 0x800000000000000e
li x20, 0x11
fdiv.d f16, f16, f19, rne # Post data-sensitive cleanup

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
