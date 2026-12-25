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
li x13, 0x692c2ac5de8c4b47
li x14, 0x7f9f1a5af4f40c1
li x15, 0x1077253ae392bcad
li x16, 0x650f43ff479af252
li x17, 0x5b3631630b225ca6
li x18, 0x79a6f6dd804a4bcf
li x19, 0x614a4a484bdcfeb6
li x20, 0x901bda265773dc4e
li x8, 0xcb6a6cf21bc8bda1
fmv.d.x f13, x8
li x8, 0x59038899a06a322a
fmv.d.x f14, x8
li x8, 0x2dd7c1d0d1d07d7a
fmv.d.x f15, x8
li x8, 0x150e006b25e257dd
fmv.d.x f16, x8
li x8, 0xf366b536ee0d32c0
fmv.d.x f17, x8
li x8, 0x1a86ecbc6562c224
fmv.d.x f18, x8
li x8, 0xd6a3c3882a014159
fmv.d.x f19, x8
li x8, 0x3b942e313febc8c9
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xcfc3b9decccaa499
sd x10, 0(x9)
li x10, 0xf4ecf572e4824315
sd x10, 8(x9)
li x10, 0x5e1ccb4a1292beae
sd x10, 16(x9)
li x10, 0xf77662b0f3271b3b
sd x10, 24(x9)
li x10, 0x9a880817172fb144
sd x10, 32(x9)
li x10, 0x4e033e181388f1f2
sd x10, 40(x9)
li x10, 0xf1d3da744739f70
sd x10, 48(x9)
li x10, 0xcc5a473f2281ca83
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffff99
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffde
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffff82
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffae
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x3b
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x27
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xfffffffffffffff3
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x76
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x17
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x17
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffff9a
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xfffffffffffffff2
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xfffffffffffffff1
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffa7
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x3d
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xf
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffff81
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffcc
sb x9, 0(x8)
li x8, 0xffffffff7fc00000
fmv.d.x f13, x8
li x8, 0xfffffffffffff
fmv.d.x f14, x8
li x8, 0x1
fmv.d.x f15, x8
li x8, 0x150e006b25e257dd
fmv.d.x f16, x8
li x8, 0xfffffffffffff
fmv.d.x f17, x8
li x8, 0xffffffff00000000
fmv.d.x f18, x8
li x8, 0xffffffff00000001
fmv.d.x f19, x8
li x8, 0xffffffff5ef34dee
fmv.d.x f20, x8
li x8, 0x1
li x9, 0x0
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0x3
li x14, 0x7f9f1a5af4f40c1
li x15, 0x0
li x16, 0x3
li x17, 0x5b3631630b225ca6
li x18, 0x79a6f6dd804a4bcf
li x19, 0x3
li x20, 0x901bda265773dc4e
fsqrt.s f20, f19, rdn # Post data-sensitive cleanup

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
