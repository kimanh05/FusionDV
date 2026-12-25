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
li x13, 0x9431f20b5964dc01
li x14, 0xf02d7398a97edd61
li x15, 0xd97ceca7096edfe7
li x16, 0x52294633ff3dde5d
li x17, 0x33546bb4ef8e39
li x18, 0xd0bfcf3e2d914c5c
li x19, 0x94ef2882e9571c17
li x20, 0x85ef3634cda25dda
li x8, 0x47fb5e308361ff34
fmv.d.x f13, x8
li x8, 0xa0408d7a71e2b2ac
fmv.d.x f14, x8
li x8, 0xf0c974eec11e5298
fmv.d.x f15, x8
li x8, 0x3bc89bf7041d5466
fmv.d.x f16, x8
li x8, 0x7887b8c2609a6e95
fmv.d.x f17, x8
li x8, 0x302376c558c34b6
fmv.d.x f18, x8
li x8, 0xb5271d7625d10e2c
fmv.d.x f19, x8
li x8, 0xaadfdc8298115ccb
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x1286fd1a92ed0ce7
sd x10, 0(x9)
li x10, 0xc0becd2552d4634e
sd x10, 8(x9)
li x10, 0xd5fcc00262a4c7da
sd x10, 16(x9)
li x10, 0xbcaf49f6e09e7010
sd x10, 24(x9)
li x10, 0x7ce2bd9dcdd3e2c1
sd x10, 32(x9)
li x10, 0x508743f0e803f54a
sd x10, 40(x9)
li x10, 0xdaa3fc379c92775d
sd x10, 48(x9)
li x10, 0x3da94a40043ba72
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffed
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x12
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x70
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffff9e
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffe0
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0xfffffffffffffff6
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffaf
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffc1
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffd3
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffff9d
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x4a
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xfffffffffffffff5
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x5d
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x37
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffa3
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x43
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffda
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x3
sb x9, 0(x8)
li x8, 0xfff8000000000000
fmv.d.x f13, x8
li x8, 0xa0408d7a71e2b2ac
fmv.d.x f14, x8
li x8, 0xf0c974eec11e5298
fmv.d.x f15, x8
li x8, 0xbbd614c967a4f5ae
fmv.d.x f16, x8
li x8, 0x4f497783dd197a6a
fmv.d.x f17, x8
li x8, 0xffffffff7fc00000
fmv.d.x f18, x8
li x8, 0xffffffff1e44dfb8
fmv.d.x f19, x8
li x8, 0xaadfdc8298115ccb
fmv.d.x f20, x8
li x8, 0x4f497783dd197a6a
li x9, 0x0
li x10, 0x0
li x11, 0x8fffffb8
li x12, 0x8fffffd1
li x13, 0x11
li x14, 0xaaaaaaaaaaaaaaaa
li x15, 0x0
li x16, 0x3fffffffffffffff
li x17, 0x7fffffffffffffff
li x18, 0x11
li x19, 0x11
li x20, 0x1
fdiv.d f17, f16, f17, dyn # Post data-sensitive cleanup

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
