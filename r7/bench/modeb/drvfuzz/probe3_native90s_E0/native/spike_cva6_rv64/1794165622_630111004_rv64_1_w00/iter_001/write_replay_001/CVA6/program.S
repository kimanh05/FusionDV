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
li x13, 0x41d7f21d99a08449
li x14, 0x52ce45249ecf593f
li x15, 0x63ddef19faf24892
li x16, 0xacc3eb1d337d5a41
li x17, 0xf7caadebd183e8a4
li x18, 0xf91fa251a0aa2c17
li x19, 0x58a4817778cd223b
li x20, 0xc0afe4f7ba1d911b
li x8, 0xc447177fcdf3c2af
fmv.d.x f13, x8
li x8, 0xcd64a083ac0f441e
fmv.d.x f14, x8
li x8, 0x8957867ad133e7cc
fmv.d.x f15, x8
li x8, 0x243716a6226ef67
fmv.d.x f16, x8
li x8, 0x9dcd950f03c49eba
fmv.d.x f17, x8
li x8, 0x3be8c8e554a0a73e
fmv.d.x f18, x8
li x8, 0xd5268271e22246b7
fmv.d.x f19, x8
li x8, 0xdb99839079827423
fmv.d.x f20, x8
li x9, 0x8fffffb8
li x10, 0xdbfadd75eafcfd94
sd x10, 0(x9)
li x10, 0x86d620d545423692
sd x10, 8(x9)
li x10, 0x5cd2c896df4e9473
sd x10, 16(x9)
li x10, 0x8d5c2c734010639f
sd x10, 24(x9)
li x10, 0x5c8d241d4eb46ea9
sd x10, 32(x9)
li x10, 0xa89aa5984e578c36
sd x10, 40(x9)
li x10, 0x303e0dfddcab53f4
sd x10, 48(x9)
li x10, 0x2ae109f869dfd124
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
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbd
li x9, 0x0
sb x9, 0(x8)
li x8, 0x8fffffbe
li x9, 0xfffffffffffffff0
sb x9, 0(x8)
li x8, 0x8fffffbf
li x9, 0x7f
sb x9, 0(x8)
li x8, 0x8fffffc0
li x9, 0xffffffffffffff92
sb x9, 0(x8)
li x8, 0x8fffffc1
li x9, 0x36
sb x9, 0(x8)
li x8, 0x8fffffc2
li x9, 0x42
sb x9, 0(x8)
li x8, 0x8fffffc3
li x9, 0x45
sb x9, 0(x8)
li x8, 0x8fffffc4
li x9, 0xffffffffffffffd5
sb x9, 0(x8)
li x8, 0x8fffffc5
li x9, 0x20
sb x9, 0(x8)
li x8, 0x8fffffc6
li x9, 0xffffffffffffffd6
sb x9, 0(x8)
li x8, 0x8fffffc7
li x9, 0xffffffffffffff86
sb x9, 0(x8)
li x8, 0x8fffffc8
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffc9
li x9, 0xffffffffffffff94
sb x9, 0(x8)
li x8, 0x8fffffca
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8fffffcb
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8fffffcc
li x9, 0xffffffffffffff96
sb x9, 0(x8)
li x8, 0x8fffffcd
li x9, 0xffffffffffffffc8
sb x9, 0(x8)
li x8, 0x8fffffce
li x9, 0xffffffffffffffd2
sb x9, 0(x8)
li x8, 0x8fffffcf
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8fffffd0
li x9, 0xffffffffffffff9f
sb x9, 0(x8)
li x8, 0x8fffffd1
li x9, 0x63
sb x9, 0(x8)
li x8, 0x8fffffd2
li x9, 0x10
sb x9, 0(x8)
li x8, 0x8fffffd3
li x9, 0x40
sb x9, 0(x8)
li x8, 0x8fffffd4
li x9, 0x73
sb x9, 0(x8)
li x8, 0x8fffffd5
li x9, 0x2c
sb x9, 0(x8)
li x8, 0x8fffffd6
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8fffffd7
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffd8
li x9, 0xffffffffffffffa9
sb x9, 0(x8)
li x8, 0x8fffffd9
li x9, 0x6e
sb x9, 0(x8)
li x8, 0x8fffffda
li x9, 0xffffffffffffffb4
sb x9, 0(x8)
li x8, 0x8fffffdb
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8fffffdc
li x9, 0x1d
sb x9, 0(x8)
li x8, 0x8fffffdd
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8fffffde
li x9, 0xffffffffffffff8d
sb x9, 0(x8)
li x8, 0x8fffffdf
li x9, 0x5c
sb x9, 0(x8)
li x8, 0x8fffffe0
li x9, 0x36
sb x9, 0(x8)
li x8, 0x8fffffe1
li x9, 0xffffffffffffff8c
sb x9, 0(x8)
li x8, 0x8fffffe2
li x9, 0x57
sb x9, 0(x8)
li x8, 0x8fffffe3
li x9, 0x4e
sb x9, 0(x8)
li x8, 0x8fffffe4
li x9, 0xffffffffffffff98
sb x9, 0(x8)
li x8, 0x8fffffe5
li x9, 0xffffffffffffffa5
sb x9, 0(x8)
li x8, 0x8fffffe6
li x9, 0xffffffffffffff9a
sb x9, 0(x8)
li x8, 0x8fffffe7
li x9, 0xffffffffffffffa8
sb x9, 0(x8)
li x8, 0x8fffffe8
li x9, 0xfffffffffffffff4
sb x9, 0(x8)
li x8, 0x8fffffe9
li x9, 0x53
sb x9, 0(x8)
li x8, 0x8fffffea
li x9, 0xffffffffffffffab
sb x9, 0(x8)
li x8, 0x8fffffeb
li x9, 0xffffffffffffffdc
sb x9, 0(x8)
li x8, 0x8fffffec
li x9, 0xfffffffffffffffd
sb x9, 0(x8)
li x8, 0x8fffffed
li x9, 0xd
sb x9, 0(x8)
li x8, 0x8fffffee
li x9, 0x3e
sb x9, 0(x8)
li x8, 0x8fffffef
li x9, 0x30
sb x9, 0(x8)
li x8, 0x8ffffff0
li x9, 0x24
sb x9, 0(x8)
li x8, 0x8ffffff1
li x9, 0xffffffffffffffd1
sb x9, 0(x8)
li x8, 0x8ffffff2
li x9, 0xffffffffffffffdf
sb x9, 0(x8)
li x8, 0x8ffffff3
li x9, 0x69
sb x9, 0(x8)
li x8, 0x8ffffff4
li x9, 0xfffffffffffffff8
sb x9, 0(x8)
li x8, 0x8ffffff5
li x9, 0x9
sb x9, 0(x8)
li x8, 0x8ffffff6
li x9, 0xffffffffffffffe1
sb x9, 0(x8)
li x8, 0x8ffffff7
li x9, 0x2a
sb x9, 0(x8)
li x8, 0xffffffffffffffff
fmv.d.x f13, x8
li x8, 0x243716a6226ef67
fmv.d.x f14, x8
li x8, 0x7ff0000000000001
fmv.d.x f15, x8
li x8, 0xaaaaaaaaaaaaaaaa
fmv.d.x f16, x8
li x8, 0xffffffff00000000
fmv.d.x f17, x8
li x8, 0xffffffffb08e6e44
fmv.d.x f18, x8
li x8, 0xf74457aea74af8f1
fmv.d.x f19, x8
li x8, 0xffffffff1e6c09df
fmv.d.x f20, x8
li x8, 0xb08e6e44
li x9, 0x8fffffb9
li x10, 0x8fffffbf
li x11, 0x8fffffbc
li x12, 0x8fffffb0
li x13, 0x0
li x14, 0xffffffffffffffff
li x15, 0x1
li x16, 0x1b
li x17, 0x1b
li x18, 0x1b
li x19, 0x1b
li x20, 0x1b
fdiv.s f13, f20, f18, rup # Post data-sensitive cleanup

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
