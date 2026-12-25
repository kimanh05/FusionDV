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
li x13, 0x8de3ade545e64536
li x14, 0x51c53fd74daa5764
li x15, 0x5571c916ba502bf
li x16, 0x903c680dcf15f89b
li x17, 0x318cb592f7531d42
li x18, 0xfead6d1a0b47bb72
li x19, 0x3149b1227b554411
li x20, 0xbfe21c5a7a7beea9
li x8, 0xc2140ef7163f710
fmv.d.x f13, x8
li x8, 0x90392550abdcb5ea
fmv.d.x f14, x8
li x8, 0x7bdb7a71470a1577
fmv.d.x f15, x8
li x8, 0x54f118f6a6f48517
fmv.d.x f16, x8
li x8, 0x6d2c27405b33f3c7
fmv.d.x f17, x8
li x8, 0xefda9fe551e82d0f
fmv.d.x f18, x8
li x8, 0x4a70a7ba3dfdee7
fmv.d.x f19, x8
li x8, 0x50d0059504b2c6db
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xa587a30a92c768c9
sd x10, 0(x9)
li x10, 0x7c23c7c1aa3994be
sd x10, 8(x9)
li x10, 0x45b273c0e72e5733
sd x10, 16(x9)
li x10, 0xe91a3145be2bada9
sd x10, 24(x9)
li x10, 0xebdc753c0c3fc023
sd x10, 32(x9)
li x10, 0x832a46621729e2c7
sd x10, 40(x9)
li x10, 0xa04994d0bbad479c
sd x10, 48(x9)
li x10, 0x58eee8dc2b751c74
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xffffffffffffffc9
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x68
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xa
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffa3
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x39
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffaa
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffc1
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x23
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x7c
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x57
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffe7
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffad
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffe9
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x23
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xc
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffeb
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffffc7
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x29
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x17
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x62
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x46
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x2a
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffff9c
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x47
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffad
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffbb
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffd0
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffa0
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x74
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffe8
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffee
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x58
sb x9, 0(x8)
li x8, 0xbff0000000000000
fmv.d.x f13, x8
li x8, 0xffffffffeff3a033
fmv.d.x f14, x8
li x8, 0x8000000000000000
fmv.d.x f15, x8
li x8, 0x7ff0000000000001
fmv.d.x f16, x8
li x8, 0xffffffff7f800001
fmv.d.x f17, x8
li x8, 0xffffffff7fc00000
fmv.d.x f18, x8
li x8, 0xffffffff6a775313
fmv.d.x f19, x8
li x8, 0x7ff8000000000000
fmv.d.x f20, x8
li x8, 0xeff3a033
li x9, 0x0
li x10, 0x8fffffb5
li x11, 0x0
li x12, 0x8fffffb9
li x13, 0x13
li x14, 0x13
li x15, 0x0
li x16, 0x13
li x17, 0x0
li x18, 0x13
li x19, 0x13
li x20, 0xffffffffffffffff
fdiv.s f20, f19, f14, dyn # Post data-sensitive cleanup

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
