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
li x13, 0xd9906c976a290448
li x14, 0x256717cf44450fa6
li x15, 0x8b821a46f49ebf2d
li x16, 0xd44afb6f2579ba98
li x17, 0x6644ecd93036fd45
li x18, 0x2fc2ab484fca273a
li x19, 0xb24255ce930cc837
li x20, 0x889ea90b38f9d63e
li x8, 0x9a9a5ba4b8580f70
fmv.d.x f13, x8
li x8, 0x4435afa9229b3914
fmv.d.x f14, x8
li x8, 0xd4f4814668b8b333
fmv.d.x f15, x8
li x8, 0x5f0946ccd343dd3f
fmv.d.x f16, x8
li x8, 0xe488cab2400e920d
fmv.d.x f17, x8
li x8, 0xa04652778d16672e
fmv.d.x f18, x8
li x8, 0xe76d18921b3c34f9
fmv.d.x f19, x8
li x8, 0xeb128f232facb1c5
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x8be0ec7f05929a61
sd x10, 0(x9)
li x10, 0xf95dbaf6c079ee3a
sd x10, 8(x9)
li x10, 0xe9634d58420b5fa0
sd x10, 16(x9)
li x10, 0xe293f2c3694f0fcf
sd x10, 24(x9)
li x10, 0x788289d909b919e0
sd x10, 32(x9)
li x10, 0xe7639bf48b732c24
sd x10, 40(x9)
li x10, 0x304208666a81d0b2
sd x10, 48(x9)
li x10, 0x4155a993290ecdf7
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x11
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
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x5f
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xb
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x58
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xf
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x9
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffff89
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x78
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x6a
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x66
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xe
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x29
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x41
sb x9, 0(x8)
li x8, 0x7ff8000000000000
fmv.d.x f13, x8
li x8, 0xffffffffffffffff
fmv.d.x f14, x8
li x8, 0x7ff8000000000000
fmv.d.x f15, x8
li x8, 0xffffffffbf800000
fmv.d.x f16, x8
li x8, 0xfffffffff4f5e461
fmv.d.x f17, x8
li x8, 0xffffffff00000000
fmv.d.x f18, x8
li x8, 0xffffffff00000000
fmv.d.x f19, x8
li x8, 0xffffffff45dc5ddf
fmv.d.x f20, x8
li x8, 0xf4f5e461
li x9, 0x0
li x10, 0x8fffffb6
li x11, 0x8fffffde
li x12, 0x8fffffc6
li x13, 0x3fffff
li x14, 0x11
li x15, 0xfffffffffffffffe
li x16, 0x14000
li x17, 0xffffffff80000584
li x18, 0x11
li x19, 0x11
li x20, 0xffffffffffffffff
fdiv.s f20, f20, f17, rup # Post data-sensitive cleanup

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
