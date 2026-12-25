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
li x13, 0x2e515c43ee41ecd8
li x14, 0xd42bf29f2cc14253
li x15, 0x3b9f69752135b010
li x16, 0x54bbc8db95897b0
li x17, 0xe4d428b485a045ee
li x18, 0x7568edb28fb878aa
li x19, 0x25a2fb13e18bd006
li x20, 0x9c02b703b5db2806
li x8, 0x73538055d4f7eba7
fmv.d.x f13, x8
li x8, 0xc8c1b43fe644aaa9
fmv.d.x f14, x8
li x8, 0xd3a79c8e7e340f47
fmv.d.x f15, x8
li x8, 0x9347e9e731a8f067
fmv.d.x f16, x8
li x8, 0xdcbb415860b7e5fc
fmv.d.x f17, x8
li x8, 0x72fc4610bb83c212
fmv.d.x f18, x8
li x8, 0x9b5abc76aeab0e5c
fmv.d.x f19, x8
li x8, 0x12ab9a7b1afd06c3
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x130635b6665a1b40
sd x10, 0(x9)
li x10, 0xf174fcf2c49f4969
sd x10, 8(x9)
li x10, 0xd4c861a89ad36a1b
sd x10, 16(x9)
li x10, 0x1bed15f80077674c
sd x10, 24(x9)
li x10, 0xf364555533c9a0c2
sd x10, 32(x9)
li x10, 0x6dadb2625711e13d
sd x10, 40(x9)
li x10, 0x1c547a65f5bd8433
sd x10, 48(x9)
li x10, 0x9bc5d2e0d907f3de
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x40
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
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffff9a
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffa8
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffe1
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x57
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffad
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x6d
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x65
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x54
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0xffffffff80000000
fmv.d.x f13, x8
li x8, 0xffffffff80000000
fmv.d.x f14, x8
li x8, 0x0
fmv.d.x f15, x8
li x8, 0xffffffff00000001
fmv.d.x f16, x8
li x8, 0xffffffff7fc00000
fmv.d.x f17, x8
li x8, 0x7ff8000000000000
fmv.d.x f18, x8
li x8, 0xffffffff7f800001
fmv.d.x f19, x8
li x8, 0x7ff0000000000001
fmv.d.x f20, x8
li x8, 0x1
li x9, 0x0
li x10, 0x8fffffb2
li x11, 0x0
li x12, 0x8fffffc4
li x13, 0x100
li x14, 0x0
li x15, 0xfffffffffffffb44
li x16, 0x0
li x17, 0x0
li x18, 0x0
li x19, 0x0
li x20, 0x0
fsqrt.s f19, f16, dyn # Post data-sensitive cleanup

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
