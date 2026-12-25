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
li x13, 0x64a68b86903d5baa
li x14, 0xc04f5d96514d955
li x15, 0x686b6774e4c2e9a6
li x16, 0xbb45f20d50d67811
li x17, 0x83a4739463f25b20
li x18, 0x6aa434ef23529d49
li x19, 0xa957b5c31c896d8e
li x20, 0xeca3272550cdc8d1
li x8, 0x9d123fdc59135e4a
fmv.d.x f13, x8
li x8, 0x118901e24b2ffb6f
fmv.d.x f14, x8
li x8, 0x3ce97157fbd40a46
fmv.d.x f15, x8
li x8, 0x35e002f9181b669b
fmv.d.x f16, x8
li x8, 0xa11b7a4146ae8b4
fmv.d.x f17, x8
li x8, 0x8e221b287868fe4
fmv.d.x f18, x8
li x8, 0x8da837c7108113d
fmv.d.x f19, x8
li x8, 0xd4a926648165ea04
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xcb0d853415740b04
sd x10, 0(x9)
li x10, 0x3a28a4b1d4c7f628
sd x10, 8(x9)
li x10, 0x9b8cd38606212b06
sd x10, 16(x9)
li x10, 0xf55d34271dea30c3
sd x10, 24(x9)
li x10, 0x9e015a8b63d705d3
sd x10, 32(x9)
li x10, 0x1d2a8564c9bbafe1
sd x10, 40(x9)
li x10, 0x2bc4fe8cf83c2dfe
sd x10, 48(x9)
li x10, 0x6b33b8ce22d453ab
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
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffb1
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x6
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x27
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x5
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0x1
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffe1
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffff85
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x2d
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x22
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffb8
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x6b
sb x9, 0(x8)
li x8, 0xffffffff00000001
fmv.d.x f13, x8
li x8, 0x7ff0000000000001
fmv.d.x f14, x8
li x8, 0x7ff8000000000000
fmv.d.x f15, x8
li x8, 0xffffffff7f7fffff
fmv.d.x f16, x8
li x8, 0xffffffff7f7fffff
fmv.d.x f17, x8
li x8, 0xffffffff00000001
fmv.d.x f18, x8
li x8, 0xffffffff7f7fffff
fmv.d.x f19, x8
li x8, 0xffffffffbf800000
fmv.d.x f20, x8
li x8, 0x1
li x9, 0x8fffffc5
li x10, 0x8fffffde
li x11, 0x8fffffd1
li x12, 0x8fffffb0
li x13, 0x0
li x14, 0x8000000000000000
li x15, 0x15
li x16, 0x15
li x17, 0x0
li x18, 0x15
li x19, 0xffffffffffffffff
li x20, 0x11
fsqrt.s f18, f14, rne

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
