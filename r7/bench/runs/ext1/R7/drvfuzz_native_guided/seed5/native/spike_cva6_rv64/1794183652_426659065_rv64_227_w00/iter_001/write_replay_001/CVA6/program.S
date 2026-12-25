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
li x13, 0x8381cd4cfca59904
li x14, 0xe44236a3230d6eb5
li x15, 0x6970069250d18ba2
li x16, 0x3d74f572caa53419
li x17, 0x3370f376e7fa4237
li x18, 0x15a6fc3c10dcf6b1
li x19, 0x603e6defc6d50d41
li x20, 0x1bc6f5e6b30f5d0f
li x8, 0xff291bff9aaa9d8a
fmv.d.x f13, x8
li x8, 0x67f3dfcd13112f41
fmv.d.x f14, x8
li x8, 0x799b3964aced06b6
fmv.d.x f15, x8
li x8, 0xa3e654860baf1700
fmv.d.x f16, x8
li x8, 0x228eb9fd38a634df
fmv.d.x f17, x8
li x8, 0xd4723fe0d16ebac3
fmv.d.x f18, x8
li x8, 0x49af0d4cc4de4850
fmv.d.x f19, x8
li x8, 0x5e7d0887200528cf
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xeff98fcbb42bcc86
sd x10, 0(x9)
li x10, 0x7ac0371691bf6ec6
sd x10, 8(x9)
li x10, 0xb4e2f9ab6b6911cf
sd x10, 16(x9)
li x10, 0xd463b0306fbac087
sd x10, 24(x9)
li x10, 0xfdade6d2f4c23455
sd x10, 32(x9)
li x10, 0x22625a47e633054
sd x10, 40(x9)
li x10, 0x351798b7fda66f83
sd x10, 48(x9)
li x10, 0x9a924d8424b4c5ab
sd x10, 56(x9)
li x8, 0
li x9, 0
li x10, 0
li x11, 0
li x12, 0
li x8, 0x8fffffb8
li x9, 0x1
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
li x9, 0xffffffffffffffcb
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0xffffffffffffff8f
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0xffffffffffffffef
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffffc6
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x6e
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0xffffffffffffffbf
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0xffffffffffffff91
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0x16
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x37
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0x7a
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0xffffffffffffffcf
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0x11
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0x6b
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xfffffffffffffff9
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffe2
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffff87
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0xffffffffffffffc0
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0xffffffffffffffba
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0xffffffffffffffb0
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffffd4
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0x55
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x34
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffc2
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0xffffffffffffffe6
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffffad
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x54
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x7e
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffffa4
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0x25
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0x26
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0x2
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xffffffffffffff83
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x6f
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffa6
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xffffffffffffffb7
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x17
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x35
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffc5
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xffffffffffffff84
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x4d
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0xffffffffffffff9a
sb x9, 0(x8)
li x8, 0x7ff0000000000001
fmv.d.x f13, x8
li x8, 0xffffffff94a6642e
fmv.d.x f14, x8
li x8, 0x7ff0000000000000
fmv.d.x f15, x8
li x8, 0xffffffff00000000
fmv.d.x f16, x8
li x8, 0xffffffff15c26c01
fmv.d.x f17, x8
li x8, 0xffffffff5f000000
fmv.d.x f18, x8
li x8, 0x7ff0000000000001
fmv.d.x f19, x8
li x8, 0x7ff8000000000000
fmv.d.x f20, x8
li x8, 0x7ff0000000000001
li x9, 0x0
li x10, 0x8fffffb7
li x11, 0x8fffffc4
li x12, 0x0
li x13, 0xffffffffffffffff
li x14, 0x11
li x15, 0x11
li x16, 0xfffffffffffe3000
li x17, 0xdce81f28ce845e39
li x18, 0xffffffffffffffff
li x19, 0x0
li x20, 0x8000000000000000
fsqrt.s f17, f20, rne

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
