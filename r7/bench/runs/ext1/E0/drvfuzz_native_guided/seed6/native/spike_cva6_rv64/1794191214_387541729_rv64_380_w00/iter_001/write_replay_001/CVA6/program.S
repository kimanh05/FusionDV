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
li x13, 0x7159792ded4ab3f0
li x14, 0x87171f31170a4e49
li x15, 0xee0ce1d5f7a464ba
li x16, 0xd3873803c39c2539
li x17, 0x1fa0974690f1f905
li x18, 0x4cdd47b019457cd2
li x19, 0xe474ee256193ac64
li x20, 0xd1875b52b8052f87
li x8, 0x418b61cee75d2b95
fmv.d.x f13, x8
li x8, 0x3e49c0d1054fe276
fmv.d.x f14, x8
li x8, 0x33f27a308a4f9efe
fmv.d.x f15, x8
li x8, 0x6db33fe9f48d5757
fmv.d.x f16, x8
li x8, 0xbd5bc80ca3f1dfe8
fmv.d.x f17, x8
li x8, 0xf8a8ac45dc539394
fmv.d.x f18, x8
li x8, 0x9d171f7e0cec7d74
fmv.d.x f19, x8
li x8, 0x2f3aa30e6897a689
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xbe313c65522f35fc
sd x10, 0(x9)
li x10, 0xa9b634ab1c5e77f0
sd x10, 8(x9)
li x10, 0x97dc211ae22b9fbd
sd x10, 16(x9)
li x10, 0xb6ecc82e44cdff75
sd x10, 24(x9)
li x10, 0xbde22bd96125d737
sd x10, 32(x9)
li x10, 0x424f49631932d790
sd x10, 40(x9)
li x10, 0xebd4e613725e2f28
sd x10, 48(x9)
li x10, 0x8403ba3f7964425a
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0xfffffffffffffffc
sb x9, 0(x8)
li x8, 0x8fffffb9
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8fffffba
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8fffffbb
li x9, 0x52
sb x9, 0(x8)
li x8, 0x8fffffbc
li x9, 0x65
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x3c
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0x31
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffbe
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x77
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x1c
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0x1a
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0x21
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffff97
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0x75
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffff
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffcd
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x44
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x2e
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0xffffffffffffffec
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffb6
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x37
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x61
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffd9
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x2b
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xffffffffffffffbd
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0xffffffffffffff90
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffffd7
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x32
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x19
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x49
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x4f
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0x28
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x2f
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0x5e
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0x72
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0x13
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0xffffffffffffffeb
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x5a
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0x64
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x79
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0x3f
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0x3
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0xffffffff5eaaaaaa
fmv.d.x f13, x8
li x8, 0xfff0000000000000
fmv.d.x f14, x8
li x8, 0x7ff0000000000000
fmv.d.x f15, x8
li x8, 0xffffffff7fc00000
fmv.d.x f16, x8
li x8, 0x7ff8000000000000
fmv.d.x f17, x8
li x8, 0x8000000000000000
fmv.d.x f18, x8
li x8, 0xaa933fe9f48d5756
fmv.d.x f19, x8
li x8, 0x41d5555555400000
fmv.d.x f20, x8
li x8, 0x7fc00000
li x9, 0x8fffffda
li x10, 0x0
li x11, 0x8fffffdb
li x12, 0x0
li x13, 0xffffffffffffffff
li x14, 0xfffffffffffff94d
li x15, 0x13
li x16, 0x0
li x17, 0x13
li x18, 0x0
li x19, 0x7fffffff
li x20, 0x3
fcvt.s.d f16, f14, rup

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
