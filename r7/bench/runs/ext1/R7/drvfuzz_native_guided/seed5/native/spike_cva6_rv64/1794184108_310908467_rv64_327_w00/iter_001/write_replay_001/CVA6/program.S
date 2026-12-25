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
li x13, 0xcb14e196152aec7
li x14, 0xdbbbc51139f3b16c
li x15, 0xcd756b24523d6146
li x16, 0x58bc731319a191c3
li x17, 0x1d2e21f27219b2ee
li x18, 0x3b75c79b99a28b5b
li x19, 0xa0059405100fdef4
li x20, 0xb46d5ff3ecff3652
li x8, 0x76cedfdd06c17ffa
fmv.d.x f13, x8
li x8, 0xeabefc097e0e81ee
fmv.d.x f14, x8
li x8, 0x6ba5c8bd45b788af
fmv.d.x f15, x8
li x8, 0xa60c60b60b863703
fmv.d.x f16, x8
li x8, 0xe7953c68a676e8d3
fmv.d.x f17, x8
li x8, 0xb5f54bfb3a3034c7
fmv.d.x f18, x8
li x8, 0xbbba69eeefca5ef2
fmv.d.x f19, x8
li x8, 0xdc9f62f0da25a0ed
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa2080ceaa996279b
sd x10, 0(x9)
li x10, 0x42732ca855c99dbb
sd x10, 8(x9)
li x10, 0x9c117dacdcb98800
sd x10, 16(x9)
li x10, 0x148ae41b6837571a
sd x10, 24(x9)
li x10, 0x40a29243db28c3b0
sd x10, 32(x9)
li x10, 0xe283b786b2b9f434
sd x10, 40(x9)
li x10, 0xaa3f9e339d70b2c3
sd x10, 48(x9)
li x10, 0x9518af0dcefe4ac2
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x27
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffffea
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x8
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffa8
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffff88
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffac
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x7d
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x57
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x37
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x1b
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffff8a
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x14
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffdb
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffa2
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffffb9
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffb7
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffffc3
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xfffffffffffffffe
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xffffffffffffffce
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x18
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffff95
sb x9, 0(x8)
li x8, 0x8000000000000000
fmv.d.x f13, x8
li x8, 0xffffffff3f800000
fmv.d.x f14, x8
li x8, 0x61a2aaeb81fa3f94
fmv.d.x f15, x8
li x8, 0x7ff8000000000000
fmv.d.x f16, x8
li x8, 0x7fffffffffffffff
fmv.d.x f17, x8
li x8, 0xffffffff4f800000
fmv.d.x f18, x8
li x8, 0x8773c3a71ce4a8a
fmv.d.x f19, x8
li x8, 0x2a2b1bf7ae5cabd4
fmv.d.x f20, x8
li x8, 0x8773c3a71ce4a8a
li x9, 0x0
li x10, 0x8fffffbb
li x11, 0x0
li x12, 0x0
li x13, 0xa8
li x14, 0x7fffffffffffffff
li x15, 0xffffffffffffffff
li x16, 0x7fffffffffffffff
li x17, 0x11
li x18, 0x11
li x19, 0x11
li x20, 0x11
fsqrt.s f13, f16, rdn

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
