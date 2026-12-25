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
li x13, 0x9c9975f7840767e7
li x14, 0xc95d28de49f830bf
li x15, 0x3897708712709f24
li x16, 0x97bb703f9d9436d6
li x17, 0x21f8d9b523b42c54
li x18, 0xe1df782584996594
li x19, 0x5a27ce41af24ce09
li x20, 0x20d9f97c1805b44c
li x8, 0xc6f444062da6ed4d
fmv.d.x f13, x8
li x8, 0x1b73f0851f37c0b6
fmv.d.x f14, x8
li x8, 0xac9c64c64ecfb7dc
fmv.d.x f15, x8
li x8, 0xbdaa735c7253eb69
fmv.d.x f16, x8
li x8, 0x367e101a2bf50f60
fmv.d.x f17, x8
li x8, 0x252abd9ee41b1c7c
fmv.d.x f18, x8
li x8, 0xf93c1393a7f2d396
fmv.d.x f19, x8
li x8, 0x962fcb17e0f6726f
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3dd16b2f5393e0b4
sd x10, 0(x9)
li x10, 0xc6a79ee7196eba7b
sd x10, 8(x9)
li x10, 0xab6524a324251c86
sd x10, 16(x9)
li x10, 0xd235981a93a6b096
sd x10, 24(x9)
li x10, 0x7d6f5304ba4fba57
sd x10, 32(x9)
li x10, 0x828bb0b68ec74cbf
sd x10, 40(x9)
li x10, 0xb03cc8f5f96b33f4
sd x10, 48(x9)
li x10, 0xd7b82e134907b9cd
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x7b
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x6e
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffa3
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x65
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x57
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x4
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffbf
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffff8e
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x7
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0xfffffffffffff
fmv.d.x f13, x8
li x8, 0x266691bbf1cfa9e2
fmv.d.x f14, x8
li x8, 0xffffffff7f800001
fmv.d.x f15, x8
li x8, 0xf56f74f47a476a41
fmv.d.x f16, x8
li x8, 0xffffffff7fc00000
fmv.d.x f17, x8
li x8, 0xffffffff00000000
fmv.d.x f18, x8
li x8, 0x800ffffffffffffe
fmv.d.x f19, x8
li x8, 0xffffffff5f61df78
fmv.d.x f20, x8
li x8, 0xf56f74f47a476a41
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0x1
li x14, 0x13
li x15, 0xffffffff80000000
li x16, 0x13
li x17, 0x0
li x18, 0x13
li x19, 0xffffffffffffffff
li x20, 0x7ffffffffffffffa
fdiv.d f15, f14, f16, rdn # Post data-sensitive cleanup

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
