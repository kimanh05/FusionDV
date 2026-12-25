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
li x13, 0xd27a0ec250d943ac
li x14, 0x6e3a623db8f8d03a
li x15, 0xa60323695bdedc3c
li x16, 0x4088c2ca3dfa64f1
li x17, 0x3f5c5124518cfd84
li x18, 0x6560da6ab2c222f4
li x19, 0xcb1025af697a62a4
li x20, 0xb572bc26d17e13ba
li x8, 0x2403efe909acfa3f
fmv.d.x f13, x8
li x8, 0xf480d76d54bfb34a
fmv.d.x f14, x8
li x8, 0x6369693c6219d1d2
fmv.d.x f15, x8
li x8, 0xb6e60e9780be13ba
fmv.d.x f16, x8
li x8, 0x2f58d1d57f165b9e
fmv.d.x f17, x8
li x8, 0x6ad48b672b77d537
fmv.d.x f18, x8
li x8, 0xb8d728f01d74731d
fmv.d.x f19, x8
li x8, 0x3867846060de18a4
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0x17cae496736b3fe8
sd x10, 0(x9)
li x10, 0x6b13669bb6939234
sd x10, 8(x9)
li x10, 0x158a4d3748c4801a
sd x10, 16(x9)
li x10, 0x51e43333e4d19a8a
sd x10, 24(x9)
li x10, 0x35b535e63698f93f
sd x10, 32(x9)
li x10, 0xb2316194538bd117
sd x10, 40(x9)
li x10, 0x3a4960506583d573
sd x10, 48(x9)
li x10, 0xbc93a46ef75555eb
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xffffffffffffffca
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x17
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffff9b
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x66
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffff80
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0xffffffffffffffc4
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x48
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x37
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffff8a
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x15
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffff8a
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffff9a
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x33
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffe4
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0x51
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x36
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffb5
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x17
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0xffffffffffffff8b
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffb2
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x65
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x50
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0x60
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x3a
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffeb
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0xfffffffffffffff7
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x6e
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffff93
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffffbc
sb x9, 0(x8)
li x8, 0x4033000000000000
fmv.d.x f13, x8
li x8, 0xffffffff7fc00000
fmv.d.x f14, x8
li x8, 0xffffffffbb9a9cb6
fmv.d.x f15, x8
li x8, 0xffffffff7f800001
fmv.d.x f16, x8
li x8, 0xffffffff7fc00000
fmv.d.x f17, x8
li x8, 0x7ff8000000000000
fmv.d.x f18, x8
li x8, 0xffffffff77dc05f4
fmv.d.x f19, x8
li x8, 0xffffffff5ecac1b5
fmv.d.x f20, x8
li x8, 0x77dc05f4
li x9, 0x8fffffa8
li x10, 0x0
li x11, 0x0
li x12, 0x0
li x13, 0xfffffffffffe3000
li x14, 0x0
li x15, 0x13
li x16, 0x1
li x17, 0xaaaaaaaaaaaaaaaa
li x18, 0x13
li x19, 0x13
li x20, 0x8000000000000000
fdiv.s f15, f15, f19, rdn # Post data-sensitive cleanup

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
