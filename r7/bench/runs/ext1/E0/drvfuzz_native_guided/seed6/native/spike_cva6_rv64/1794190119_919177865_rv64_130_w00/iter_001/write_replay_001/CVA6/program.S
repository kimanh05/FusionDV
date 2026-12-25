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
li x13, 0x93d2c2c8ec2086ec
li x14, 0x5e44b79739044c5c
li x15, 0x9699fe2950f8ee42
li x16, 0x620d14c12600ac5b
li x17, 0x1f0de28ca10c155
li x18, 0x84e20d82afa9fe9e
li x19, 0x16668b3d4b485228
li x20, 0x6db8768d4c7cfb2d
li x8, 0xccf92680068a618
fmv.d.x f13, x8
li x8, 0x66f43e31bf79d3f
fmv.d.x f14, x8
li x8, 0xca079fb3aa25f07
fmv.d.x f15, x8
li x8, 0xc9a10320e87ddf69
fmv.d.x f16, x8
li x8, 0xd9bfbd6cc584a4b2
fmv.d.x f17, x8
li x8, 0xcb5aaefac6fb1eb5
fmv.d.x f18, x8
li x8, 0x5a010e62a8982815
fmv.d.x f19, x8
li x8, 0x5a12d9ed0753500c
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x3bd9e0cf4dae4293
sd x10, 0(x9)
li x10, 0x325082a176313d0e
sd x10, 8(x9)
li x10, 0x293438c4aa373320
sd x10, 16(x9)
li x10, 0xda527f3d674c747e
sd x10, 24(x9)
li x10, 0xdcd4fd187d15bd01
sd x10, 32(x9)
li x10, 0x8fd764b2982d490c
sd x10, 40(x9)
li x10, 0x63eb217792b56c2f
sd x10, 48(x9)
li x10, 0x6dcf9f7a2d596c46
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffae
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xe
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffa1
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x37
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x38
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x29
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x4c
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x67
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffeb
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x6c
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x59
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x6d
sb x9, 0(x8)
li x8, 0xffffffffdbc6c3e8
fmv.d.x f13, x8
li x8, 0xffffffff00000001
fmv.d.x f14, x8
li x8, 0xffffffffeeb12180
fmv.d.x f15, x8
li x8, 0x7fffffff
fmv.d.x f16, x8
li x8, 0xffffffff1a3504f3
fmv.d.x f17, x8
li x8, 0x7ff8000000000000
fmv.d.x f18, x8
li x8, 0x7ff8000000000000
fmv.d.x f19, x8
li x8, 0x6bcc865b54ffe14e
fmv.d.x f20, x8
li x8, 0xdbc6c3e8
li x9, 0x0
li x10, 0x8fffffb2
li x11, 0x0
li x12, 0x8fffffb8
li x13, 0xd
li x14, 0x0
li x15, 0x0
li x16, 0x1
li x17, 0xd
li x18, 0xd
li x19, 0xd
li x20, 0x7fffffff
fdiv.s f17, f15, f13, rup # Post data-sensitive cleanup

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
