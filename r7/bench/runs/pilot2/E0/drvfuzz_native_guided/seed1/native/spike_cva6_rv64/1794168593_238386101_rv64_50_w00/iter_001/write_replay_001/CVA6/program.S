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
li x13, 0x638ea42ac4768e6d
li x14, 0x6187cd2af6640171
li x15, 0xbcfc064013c7a993
li x16, 0x20893558df344a6f
li x17, 0xbdc0faf34ea03785
li x18, 0x350b617493e32e1c
li x19, 0x955dbd4f1bc024a4
li x20, 0xe6e6ca1618c873a0
li x8, 0xd92a2989c743aac0
fmv.d.x f13, x8
li x8, 0x9bcb19658fad958f
fmv.d.x f14, x8
li x8, 0x40d0ee23610698e1
fmv.d.x f15, x8
li x8, 0x6f98d4282eed8a82
fmv.d.x f16, x8
li x8, 0x6bae68c6d7432602
fmv.d.x f17, x8
li x8, 0x6cee75b6f79821b6
fmv.d.x f18, x8
li x8, 0xc4097702f7fac2b
fmv.d.x f19, x8
li x8, 0x166b9746e9b3aecc
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x87ea970c33e36dc7
sd x10, 0(x9)
li x10, 0xaa625bf5da230f76
sd x10, 8(x9)
li x10, 0x707ab1da41e99751
sd x10, 16(x9)
li x10, 0x7976e3a1d380385e
sd x10, 24(x9)
li x10, 0x3809456426d07fec
sd x10, 32(x9)
li x10, 0x4394ac75a6608f91
sd x10, 40(x9)
li x10, 0xc2d5aa7682daa399
sd x10, 48(x9)
li x10, 0x64174c19e701a22
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x0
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
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffe3
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x26
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x9
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffa3
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffc1
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x41
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x6
sb x9, 0(x8)
li x8, 0xffffffff7fc00000
fmv.d.x f13, x8
li x8, 0x7ff8000000000000
fmv.d.x f14, x8
li x8, 0x8000000000000000
fmv.d.x f15, x8
li x8, 0x6dd01d88a9b8c55a
fmv.d.x f16, x8
li x8, 0x8000000000000000
fmv.d.x f17, x8
li x8, 0xffffffff00000001
fmv.d.x f18, x8
li x8, 0xffffffff7fc00000
fmv.d.x f19, x8
li x8, 0xffffffff7fc00000
fmv.d.x f20, x8
li x8, 0x1
li x9, 0x8fffffad
li x10, 0x0
li x11, 0x0
li x12, 0x8fffffb0
li x13, 0x1
li x14, 0xffffffff80000015
li x15, 0x0
li x16, 0x7fffffffffffffff
li x17, 0xffffffff8000059d
li x18, 0x15
li x19, 0xffffffffffffffff
li x20, 0x15
fsqrt.s f14, f18, rdn # Post data-sensitive cleanup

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
